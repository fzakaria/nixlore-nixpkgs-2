From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airgeddon: init at 11.01
Date: Sun, 22 May 2022 15:13:46 +0000
Message-ID: <173885.rc878883672@nixpkgs.nixlore.dev>
In-Reply-To: <173885.patch.1e5b8da09de9@nixpkgs.nixlore.dev>
References: <173885@nixpkgs.nixlore.dev> <173885.patch.1e5b8da09de9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173885#discussion_r878883672
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/airgeddon/default.nix b/pkgs/tools/networking/airgeddon/default.nix
> @@ -0,0 +1,126 @@
> [...]
> +    owner = "v1s1t0r1sh3r3";
> +    repo = "airgeddon";
> +    rev = "v${version}";
> +    sha256 = "3TjaLEcerRk69Ys4kj7vOMCRUd0ifFJzL4MB5ifoK68=";
> +  };
> +
> +  strictDeps = true;
> +  buildInputs = [ makeWrapper ];

```suggestion
  nativeBuildInputs = [ makeWrapper ];
```
This is supposed to only be ran in the build machine, so nativeBuildInputs is the correct choice afaik.
