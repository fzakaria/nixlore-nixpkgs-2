From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kinect-audio-setup: init at 0.5
Date: Sat, 15 May 2021 10:16:31 +0000
Message-ID: <121881.rc632926694@nixpkgs.nixlore.dev>
In-Reply-To: <121881.patch.100a01c27277@nixpkgs.nixlore.dev>
References: <121881@nixpkgs.nixlore.dev> <121881.patch.100a01c27277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121881#discussion_r632926694
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kinect-audio-setup/default.nix b/pkgs/os-specific/linux/kinect-audio-setup/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    url = "git://git.ao2.it/kinect-audio-setup.git";
> +    rev = "v${version}";
> +    sha256 = "sha256-bFwmWh822KvFwP/0Gu097nF5K2uCwCLMB1RtP7k+Zt0=";
> +  };
> +
> +  patches = [
> +    ./libusb-1-import-path.patch
> +    ./udev-rules-extra-devices.patch

It would be good to have a short comment for each patch that explains its purpose. You can already see that when you open the patch, but I think it is nice to have each description available on a glance. (This is a "nice to have", not a requirement for merge).
