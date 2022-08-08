From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hysteria: init at 1.1.0
Date: Mon, 08 Aug 2022 04:50:18 +0000
Message-ID: <184591.rc939820966@nixpkgs.nixlore.dev>
In-Reply-To: <184591.rc939659797@nixpkgs.nixlore.dev>
References: <184591@nixpkgs.nixlore.dev> <184591.rc939659797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184591#discussion_r939820966
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/hysteria/default.nix b/pkgs/tools/networking/hysteria/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  vendorSha256 = "sha256-oxCZ4+E3kffHr8ca9BKCSYcSWQ8jwpzrFs0fvCvZyJE=";
> +  proxyVendor = true;
> +
> +  # Network required
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "feature-packed proxy & relay utility optimized for lossy, unstable connections";

Since the description comes from upstream, and is short enough, I think it's fine.

For example, look at how it renders on https://search.nixos.org (obviously I edited the page to show this in comparison to another package):

https://user-images.githubusercontent.com/78392041/183341568-d50f1457-e7fd-4d7a-910e-c02834e68197.png

It includes detail about its strengths, like `ripgrep`'s does.
