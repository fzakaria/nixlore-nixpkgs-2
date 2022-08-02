From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iaito: 5.7.0 -> 5.7.2
Date: Tue, 02 Aug 2022 06:46:53 +0000
Message-ID: <184625.rc935174891@nixpkgs.nixlore.dev>
In-Reply-To: <184625.patch.cf885915b321@nixpkgs.nixlore.dev>
References: <184625@nixpkgs.nixlore.dev> <184625.patch.cf885915b321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184625#discussion_r935174891
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/iaito/default.nix b/pkgs/tools/security/iaito/default.nix
> @@ -48,14 +56,15 @@ stdenv.mkDerivation rec {
> [...]
>      longDescription = ''
> -      The official graphical interface for radare2, a libre reverse engineering
> -      framework.
> +      iaito is the official graphical interface of radare2. It's the
> +      continuation of Cutter for radare2 after the Rizin fork.
>      '';
> -    homepage = "https://github.com/radareorg/iaito";
> +    homepage = "https://rada.re/n/iaito.html";

We should link directly to the redirect's location.

```suggestion
    homepage = "https://radare.org/n/iaito.html";
```
