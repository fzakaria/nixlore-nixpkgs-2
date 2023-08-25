From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gobble: init at 1.3
Date: Fri, 25 Aug 2023 09:32:17 +0000
Message-ID: <251335.rc1305429025@nixpkgs.nixlore.dev>
In-Reply-To: <251335.patch.77f65ff563d2@nixpkgs.nixlore.dev>
References: <251335@nixpkgs.nixlore.dev> <251335.patch.77f65ff563d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251335#discussion_r1305429025
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/gobble/default.nix b/pkgs/tools/X11/gobble/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  pname = "gobble";
> +  version = "1.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "EmperorPenguin18";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-g4154Axvjp9jbE0lvMeNGM+v2UxkAsZqt9kPv5bhVK8=";

This is preferred now AFAIK, but not a blocking concern.
```suggestion
    hash = "sha256-g4154Axvjp9jbE0lvMeNGM+v2UxkAsZqt9kPv5bhVK8=";
```
