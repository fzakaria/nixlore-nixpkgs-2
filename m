From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide/applications: add `sourceType` `binaryNativeCode` for many packages
Date: Tue, 14 Jun 2022 19:49:01 +0000
Message-ID: <176823.rc897259676@nixpkgs.nixlore.dev>
In-Reply-To: <176823.patch.466c2e342a68@nixpkgs.nixlore.dev>
References: <176823@nixpkgs.nixlore.dev> <176823.patch.466c2e342a68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176823#discussion_r897259676
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/baudline/default.nix b/pkgs/applications/audio/baudline/default.nix
> @@ -63,6 +63,7 @@ stdenv.mkDerivation rec {
>      # See http://www.baudline.com/faq.html#licensing_terms.

Can you share a bit of info how this change was generated? Particularly how were "packages where binary native code makes it from the downloaded src to the output" packages identified?
