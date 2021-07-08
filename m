From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kinect-audio-setup: init at 0.5
Date: Thu, 08 Jul 2021 20:50:35 +0000
Message-ID: <121881.rc666509742@nixpkgs.nixlore.dev>
In-Reply-To: <121881.rc632926374@nixpkgs.nixlore.dev>
References: <121881@nixpkgs.nixlore.dev> <121881.rc632926374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121881#discussion_r666509742
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kinect-audio-setup/default.nix b/pkgs/os-specific/linux/kinect-audio-setup/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +, requireFile
> +, pkg-config
> +, libusb1
> +, p7zip
> +}:
> +
> +let
> +  firmwareUrl = "https://download.microsoft.com/download/F/9/9/F99791F2-D5BE-478A-B77A-830AD14950C3/KinectSDK-v1.0-beta2-x86.msi";

I see. Thank you for adding the comment.
