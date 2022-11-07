From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovide: 0.10.1 -> 0.10.3
Date: Mon, 07 Nov 2022 08:56:40 +0000
Message-ID: <199915.rc1015154591@nixpkgs.nixlore.dev>
In-Reply-To: <199915@nixpkgs.nixlore.dev>
References: <199915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199915#discussion_r1015154591
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/neovide/Cargo.lock.patch b/pkgs/applications/editors/neovim/neovide/Cargo.lock.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/Cargo.lock
> ++++ b/Cargo.lock
> +@@ -1339,7 +1339,7 @@ checksum = "e1bcdd74c20ad5d95aacd60ef9ba40fdf77f767051040541df557b7a9b2a2121"
> + 
> + [[package]]
> + name = "neovide"
> +-version = "0.10.1"
> ++version = "0.10.2"

wouldn't it be easier to use a regex rather than a patch ? i am ok with both. Did they just forget to tag the repo ?
