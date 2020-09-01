From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numworks: init udev rules and module
Date: Tue, 01 Sep 2020 13:25:43 +0000
Message-ID: <96831.rc481135220@nixpkgs.nixlore.dev>
In-Reply-To: <96831.rc480871226@nixpkgs.nixlore.dev>
References: <96831@nixpkgs.nixlore.dev> <96831.rc480871226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96831#discussion_r481135220
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/numworks-udev-rules/default.nix b/pkgs/os-specific/linux/numworks-udev-rules/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  installPhase = ''
> +    install -Dm 644 "${udevRules}" "$out/lib/udev/rules.d/50-numworks-calculator.rules"
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Udev rules for Numworks calculators";
> +    homepage = "https://numworks.com";
> +    license = licenses.gpl3;

Wrote that as default. I've been contacting numworks to ask them under which license this file is protected. Waiting for there answer...
