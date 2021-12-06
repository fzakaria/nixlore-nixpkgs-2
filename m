From: "hyshka" <hyshka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psitransfer: init at 2.0.1
Date: Mon, 06 Dec 2021 18:33:08 +0000
Message-ID: <148054.rc763268343@nixpkgs.nixlore.dev>
In-Reply-To: <148054.rc762189061@nixpkgs.nixlore.dev>
References: <148054@nixpkgs.nixlore.dev> <148054.rc762189061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148054#discussion_r763268343
X-GitHub-Login: hyshka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/psitransfer/default.nix b/pkgs/servers/psitransfer/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +      url
> +      = "https://github.com/psi-4ward/psitransfer/releases/download/v${version}/psitransfer-v${version}.tar.gz";
> +      sha256 = "mfldWTVmfcIRa+1g8YDnQqem5YmrFRfCxJoitWcXvns=";
> +      stripRoot = false;
> +    };
> +
> +    meta = with lib; {
> +      inherit version;

@SuperSandro2000 Thanks for your review. I removed the version here, this hasn't been updated in the CONTRIBUTING.md yet.

I added description and license as well, though those have been defined by `node2nix` in `node-packages.nix`.

I also added myself as the maintainer which would be pending on [this PR](https://github.com/NixOS/nixpkgs/pull/149095).
