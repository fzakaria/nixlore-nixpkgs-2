From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Lokalize: Init at 19.12.3
Date: Sun, 19 Jul 2020 19:10:46 +0000
Message-ID: <89743.rc456943916@nixpkgs.nixlore.dev>
In-Reply-To: <89743.patch.5ef0a464f915@nixpkgs.nixlore.dev>
References: <89743@nixpkgs.nixlore.dev> <89743.patch.5ef0a464f915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89743#discussion_r456943916
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/lokalize.nix b/pkgs/applications/kde/lokalize.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  nativeBuildInputs = [ pkg-config extra-cmake-modules cmake  ];
> +
> +  buildInputs = [ kross qtscript hunspell kactivities qtbase ];
> +
> +  meta = with lib; {
> +    description = "Computer-aided translation system that focuses on productivity and quality assurance";
> +    license = licenses.mit;

```suggestion
    license = licenses.gpl2Plus;
```
