From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wargus: init at 2.4.3
Date: Sat, 02 Jan 2021 09:01:04 +0000
Message-ID: <98665.rc550861039@nixpkgs.nixlore.dev>
In-Reply-To: <98665.patch.50847e0b174a@nixpkgs.nixlore.dev>
References: <98665@nixpkgs.nixlore.dev> <98665.patch.50847e0b174a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98665#discussion_r550861039
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/wargus/stratagus.nix b/pkgs/games/wargus/stratagus.nix
> @@ -0,0 +1,35 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "wargus";
> +    repo = "stratagus";
> +    rev = "v${version}";
> +    sha256 = "128m5n9axq007xi8a002ig7d4dyw8j060542x220ld66ibfprhcn";
> +  };
> +
> +  nativeBuildInputs = [ cmake pkgconfig ];

```suggestion
  nativeBuildInputs = [ cmake pkg-config ];
```
