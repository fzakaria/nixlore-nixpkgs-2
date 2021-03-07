From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gxkb: init at 0.9.0
Date: Sun, 07 Mar 2021 11:30:31 +0000
Message-ID: <115323.rc589015664@nixpkgs.nixlore.dev>
In-Reply-To: <115323.patch.c52c5cde0fab@nixpkgs.nixlore.dev>
References: <115323@nixpkgs.nixlore.dev> <115323.patch.c52c5cde0fab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115323#discussion_r589015664
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gxkb/default.nix b/pkgs/applications/misc/gxkb/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "zen-tools";
> +    repo = "gxkb";
> +    rev = "v${version}";
> +    sha256 = "1fmppvpfz8rip71agsc464fdz423qw0xy8i3pcic14cy5gcwh069";
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig autoreconfHook ];

```suggestion
  nativeBuildInputs = [ pkg-config autoreconfHook ];
```
