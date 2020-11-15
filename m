From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 246.6 -> 247
Date: Sun, 15 Nov 2020 11:44:07 +0000
Message-ID: <102355.rc523747217@nixpkgs.nixlore.dev>
In-Reply-To: <102355.patch.ef050bc3d18d@nixpkgs.nixlore.dev>
References: <102355@nixpkgs.nixlore.dev> <102355.patch.ef050bc3d18d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102355#discussion_r523747217
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -70,6 +71,7 @@
>  , withMachined ? true
>  , withNetworkd ? true
>  , withNss ? true
> +, withOomd ? true

is there anything in here that users need to configure? Can we test it being present in a VM test?
