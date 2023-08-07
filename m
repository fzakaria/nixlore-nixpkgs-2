From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ego: init at 1.1.7
Date: Mon, 07 Aug 2023 14:32:40 +0000
Message-ID: <247736.rc1285956113@nixpkgs.nixlore.dev>
In-Reply-To: <247736.patch.06f8ee14c540@nixpkgs.nixlore.dev>
References: <247736@nixpkgs.nixlore.dev> <247736.patch.06f8ee14c540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247736#discussion_r1285956113
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ego/default.nix b/pkgs/tools/misc/ego/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    repo = "ego";
> +    rev = version;
> +    hash = "sha256-613RM7Ldye0wHAH3VMhzhyT5WVTybph3gS/WNMrsgGI=";
> +  };
> +
> +  buildInputs = [ acl ];
> +
> +  nativeBuildInputs = [ makeWrapper ];

```suggestion
  nativeBuildInputs = [ makeBinaryWrapper ];
```
