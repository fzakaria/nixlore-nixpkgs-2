From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd-sysupdate: init
Date: Tue, 18 Jul 2023 15:45:57 +0000
Message-ID: <243995.rc1266974232@nixpkgs.nixlore.dev>
In-Reply-To: <243995.rc1266613806@nixpkgs.nixlore.dev>
References: <243995@nixpkgs.nixlore.dev> <243995.rc1266613806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243995#discussion_r1266974232
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/sysupdate.nix b/nixos/modules/system/boot/systemd/sysupdate.nix
> @@ -0,0 +1,87 @@
> [...]
> +in
> +{
> +  options.systemd.sysupdate = {
> +
> +    enable = lib.mkEnableOption (lib.mdDoc "systemd-sysupdate") // {
> +      description = lib.mdDoc ''
> +        Atomically update the host OS, container images, portable service
> +        images or other sources.

Yes you're right. I added some more options that I believe are necessary and added some comments to the test. Please let me know if there's anything else to clear up.
