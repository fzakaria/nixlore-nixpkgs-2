From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosh: 1.3.2 -> 1.4.0
Date: Thu, 27 Oct 2022 12:04:21 +0000
Message-ID: <198021.rc1006783314@nixpkgs.nixlore.dev>
In-Reply-To: <198021.rc1006566377@nixpkgs.nixlore.dev>
References: <198021@nixpkgs.nixlore.dev> <198021.rc1006566377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198021#discussion_r1006783314
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mosh/default.nix b/pkgs/tools/networking/mosh/default.nix
> @@ -4,11 +4,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "mosh";
> -  version = "1.3.2";
> +  version = "1.4.0";
>  
>    src = fetchurl {

Yeah, `fetchFromGitHub` is preferred because it is smart on if it downloads from the tarball or a git clone depending on the inputs. Also, it looks more cleaner and it is easier to review (the owner/repo names are attributes instead of being hidden in the URL).
