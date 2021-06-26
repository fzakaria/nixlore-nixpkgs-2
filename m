From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kinect-audio-setup: init at 0.5
Date: Sat, 26 Jun 2021 22:30:43 +0000
Message-ID: <121881.rc659232996@nixpkgs.nixlore.dev>
In-Reply-To: <121881.rc632926374@nixpkgs.nixlore.dev>
References: <121881@nixpkgs.nixlore.dev> <121881.rc632926374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121881#discussion_r659232996
X-GitHub-Login: berbiche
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

Hi, I left a comment in the source code in this regard.

This is the last known tested firmware by the upstream project. I did not test other firmware revisions as my Kinect v1 microphone worked without any issue on Linux.
