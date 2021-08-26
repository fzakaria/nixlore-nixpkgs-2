From: "alarsyo" <alarsyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bandwhich: patch dependency to avoid panics
Date: Thu, 26 Aug 2021 14:59:41 +0000
Message-ID: <135804.rc696716356@nixpkgs.nixlore.dev>
In-Reply-To: <135804@nixpkgs.nixlore.dev>
References: <135804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135804#discussion_r696716356
X-GitHub-Login: alarsyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/bandwhich/linked-hash-map.patch b/pkgs/tools/networking/bandwhich/linked-hash-map.patch
> @@ -0,0 +1,3185 @@
> [...]
> + version = "1.0.0"
> + source = "registry+https://github.com/rust-lang/crates.io-index"
> ++checksum = "3286f09f7d4926fc486334f28d8d2e6ebe4f7f9994494b6dab27ddfad2c9b11b"
> + 
> + [[package]]
> + name = "linked-hash-map"
> +-version = "0.5.2"
> ++version = "0.5.4"

Relevant part of the patch here.
