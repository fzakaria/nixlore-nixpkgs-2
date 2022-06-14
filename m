From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide/applications: add `sourceType` `binaryNativeCode` for many packages
Date: Tue, 14 Jun 2022 19:52:43 +0000
Message-ID: <176823.rc897262954@nixpkgs.nixlore.dev>
In-Reply-To: <176823.rc897259676@nixpkgs.nixlore.dev>
References: <176823@nixpkgs.nixlore.dev> <176823.rc897259676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176823#discussion_r897262954
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/baudline/default.nix b/pkgs/applications/audio/baudline/default.nix
> @@ -63,6 +63,7 @@ stdenv.mkDerivation rec {
>      # See http://www.baudline.com/faq.html#licensing_terms.

A few methods.

A first pass to find candidates used a grep for either architecture names in urls or uses of `patchelf`. Then I would look manually at the source package(s) if I had any doubts and try and figure out if the binaries made it to the output.
