From: "shikanime" <shikanime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crc: init at 2.4.1
Date: Mon, 18 Jul 2022 10:47:40 +0000
Message-ID: <173681.rc923223773@nixpkgs.nixlore.dev>
In-Reply-To: <173681.rc923184053@nixpkgs.nixlore.dev>
References: <173681@nixpkgs.nixlore.dev> <173681.rc923184053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173681#discussion_r923223773
X-GitHub-Login: shikanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/crc/default.nix b/pkgs/applications/networking/cluster/crc/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +, runtimeShell
> +, coreutils
> +}:
> +
> +buildGoModule rec {
> +  pname = "crc";
> +  version = "2.4.1";
> +  gitCommit = "6b954d4";

I completely remove it since it doesn't provide much information since it already print the semver.
