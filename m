From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-firmware: remove fod usage
Date: Tue, 21 Mar 2023 14:22:37 +0000
Message-ID: <222187.rc1143467510@nixpkgs.nixlore.dev>
In-Reply-To: <222187.patch.aee2fc77ddf6@nixpkgs.nixlore.dev>
References: <222187@nixpkgs.nixlore.dev> <222187.patch.aee2fc77ddf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222187#discussion_r1143467510
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/linux-firmware/default.nix b/pkgs/os-specific/linux/firmware/linux-firmware/default.nix
> @@ -1,29 +1,23 @@
> -let
> -  source = import ./source.nix;

shouldn't this also delete the `source.nix`, since it's now unused
