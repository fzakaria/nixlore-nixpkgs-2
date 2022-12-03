From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dcpj315w{lpr, -cupswrapper}: init at 1.1.3
Date: Sat, 03 Dec 2022 08:53:41 +0000
Message-ID: <162871.rc1038751516@nixpkgs.nixlore.dev>
In-Reply-To: <162871.patch.bf93d98e9e94@nixpkgs.nixlore.dev>
References: <162871@nixpkgs.nixlore.dev> <162871.patch.bf93d98e9e94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162871#discussion_r1038751516
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/brother/dcpj315w/default.nix b/pkgs/misc/cups/drivers/brother/dcpj315w/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +
> +      mkdir -p $out/share/cups/model
> +      ln -s $out/opt/brother/Printers/${model}/cupswrapper/brother_${model}_printer_en.ppd $out/share/cups/model/
> +    '';
> +
> +    meta = with lib; {
> +      homepage = "http://www.brother.com/";
> +      description = "Brother ${model} printer CUPS wrapper driver";

[see above](https://github.com/NixOS/nixpkgs/pull/162871/files#r1038751386)
