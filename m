From: "rehno-lindeque" <rehno-lindeque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hw-probe: init at 1.6.4
Date: Fri, 15 Apr 2022 13:54:23 +0000
Message-ID: <168787.rc851283090@nixpkgs.nixlore.dev>
In-Reply-To: <168787.patch.75424ac7939a@nixpkgs.nixlore.dev>
References: <168787@nixpkgs.nixlore.dev> <168787.patch.75424ac7939a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168787#discussion_r851283090
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/hw-probe/default.nix b/pkgs/tools/system/hw-probe/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +, dmidecode
> +, smartmontools
> +, pciutils
> +, usbutils
> +, edid-decode
> +
> +# Recommended
> +, withRecommended ? false # Install recommended tools

I left this as `false` because I noticed that a similar flag is false for inxi: https://github.com/NixOS/nixpkgs/blob/590fa80026dbaa004db6ea68d0697fff2ac4711d/pkgs/tools/system/inxi/default.nix#L3

Not sure what best practice is
