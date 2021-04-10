From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kicad: include desktop, icon and mime files
Date: Sat, 10 Apr 2021 18:18:52 +0000
Message-ID: <119055.rc611076895@nixpkgs.nixlore.dev>
In-Reply-To: <119055.patch.b5c90bb4da05@nixpkgs.nixlore.dev>
References: <119055@nixpkgs.nixlore.dev> <119055.patch.b5c90bb4da05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119055#discussion_r611076895
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
> @@ -227,10 +229,19 @@ stdenv.mkDerivation rec {
>  
>          # link in the CLI utils
>          (map (util: "ln -s ${base}/bin/${util} $out/bin/${util}") utils)
> +
> +        "runHook postInstall"

any idea why this has to be added explicitly?
