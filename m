From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Kuma: init at 1.4.0 (missing components)
Date: Wed, 10 Nov 2021 12:13:41 +0000
Message-ID: <145166.rc746529683@nixpkgs.nixlore.dev>
In-Reply-To: <145166.patch.c60adb947e36@nixpkgs.nixlore.dev>
References: <145166@nixpkgs.nixlore.dev> <145166.patch.c60adb947e36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145166#discussion_r746529683
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kuma/default.nix b/pkgs/applications/networking/cluster/kuma/default.nix
> @@ -1,19 +1,39 @@
> [...]
> +, fetchFromGitHub
> +, buildGoModule
> +, coredns
> +, isFull ? true
> +, enableGateway ? false
> +, pname ? "kuma"
> +, version ? "1.3.1"
> +, components ? ["kumactl"] ++ lib.optionals isFull [

Put the ++ and the rest of the line on the next line
