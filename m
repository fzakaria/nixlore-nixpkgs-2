From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thermald: 2.2 -> 2.3
Date: Wed, 16 Sep 2020 16:19:53 +0000
Message-ID: <97469.rc489563456@nixpkgs.nixlore.dev>
In-Reply-To: <97469.patch.5cae66cb841d@nixpkgs.nixlore.dev>
References: <97469@nixpkgs.nixlore.dev> <97469.patch.5cae66cb841d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97469#discussion_r489563456
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/thermald/default.nix b/pkgs/tools/system/thermald/default.nix
> @@ -33,10 +60,13 @@ stdenv.mkDerivation rec {
>      cp ./data/thermal-conf.xml $out/etc/thermald/
>    '';
>  
> +  outputDevdoc = "out";

Could you keep it in a separate output (`outputs = [ "out" "devdoc" ];`) and also respect https://discourse.nixos.org/t/document-attribute-ordering-in-package-expressions/4887?
