From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_soupault:_4.4.0_=E2=86=92_4.5.0?=
Date: Tue, 11 Apr 2023 13:30:18 +0000
Message-ID: <225735.rc1162821715@nixpkgs.nixlore.dev>
In-Reply-To: <225735.rc1162809638@nixpkgs.nixlore.dev>
References: <225735@nixpkgs.nixlore.dev> <225735.rc1162809638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225735#discussion_r1162821715
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/soupault/default.nix b/pkgs/tools/typesetting/soupault/default.nix
> @@ -22,19 +21,30 @@ ocamlPackages.buildDunePackage {
> [...]
> +    sha256 = "sha256-LrDP3IX+UARUN98O8yP7lbyWGg2JT7+MtJumW00IiYw=";
>    };
>  
>    buildInputs = with ocamlPackages; [
>      base64
> -    camomile
> +    camlp-streams
> +    (import ./camomile-2_0_0.nix { inherit lib ocamlPackages; })

You've missed prior conversations... addressed in https://github.com/NixOS/nixpkgs/pull/225735#issuecomment-1503225063
