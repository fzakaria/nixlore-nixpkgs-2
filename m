From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kinect-audio-setup: init at 0.5
Date: Thu, 08 Jul 2021 20:56:51 +0000
Message-ID: <121881.rc666513386@nixpkgs.nixlore.dev>
In-Reply-To: <121881.rc632926694@nixpkgs.nixlore.dev>
References: <121881@nixpkgs.nixlore.dev> <121881.rc632926694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121881#discussion_r666513386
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

I'm aware that the patches contain the comments, I just think it is more convenient to have that information right next to the patch name. But as I said, that's not mandatory.

It is a shame that the project is inactive. It makes me a bit hesitant about merging. It has very little logic and is still relevant though, so it is probably okay in this case.
