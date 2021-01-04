From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shipyard: init at 0.1.17
Date: Mon, 04 Jan 2021 06:44:29 +0000
Message-ID: <94561.rc551140363@nixpkgs.nixlore.dev>
In-Reply-To: <94561.patch.6780f6c60714@nixpkgs.nixlore.dev>
References: <94561@nixpkgs.nixlore.dev> <94561.patch.6780f6c60714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94561#discussion_r551140363
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/shipyard/default.nix b/pkgs/tools/virtualization/shipyard/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  vendorSha256 = "0gib9s09lz91wawbms9zq4wc5k6bdxfzpxm8q92h0bsjw1bj1hzs";
> +
> +  buildFlagsArray = [
> +    "-ldflags="
> +    "-s"
> +    "-w"
> +    "-X"
> +    "main.version=${version}"

Nit: usually it is done differently. See https://nixos.org/manual/nixpkgs/unstable/#ex-goBuildFlags-noarray
