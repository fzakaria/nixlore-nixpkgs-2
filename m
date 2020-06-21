From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gem: init at 2020-03-26
Date: Sun, 21 Jun 2020 16:06:22 +0000
Message-ID: <89192.rc443233724@nixpkgs.nixlore.dev>
In-Reply-To: <89192.rc443212556@nixpkgs.nixlore.dev>
References: <89192@nixpkgs.nixlore.dev> <89192.rc443212556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89192#discussion_r443233724
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pd-plugins/gem/default.nix b/pkgs/applications/audio/pd-plugins/gem/default.nix
> @@ -0,0 +1,64 @@
> [...]
> + }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "gem";
> +  # The patch below applies to the latest release (v0.94), but then the build
> +  # fails. I didn't track down what changed between that version and the
> +  # current master that fixes the build on Nix
> +  version = "unstable-2020-03-26";

thx, fixed
