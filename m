From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gem: init at 2020-03-26
Date: Sun, 21 Jun 2020 12:00:44 +0000
Message-ID: <89192.rc443212556@nixpkgs.nixlore.dev>
In-Reply-To: <89192.patch.8ea4f5dea393@nixpkgs.nixlore.dev>
References: <89192@nixpkgs.nixlore.dev> <89192.patch.8ea4f5dea393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89192#discussion_r443212556
X-GitHub-Login: mmilata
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

Version [must start with a digit](https://nixos.org/nixpkgs/manual/#sec-package-naming), the "unstable" should go into `pname`.
