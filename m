From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovide: 0.10.1 -> 0.10.3
Date: Mon, 07 Nov 2022 12:51:28 +0000
Message-ID: <199915.rc1015384550@nixpkgs.nixlore.dev>
In-Reply-To: <199915.rc1015154591@nixpkgs.nixlore.dev>
References: <199915@nixpkgs.nixlore.dev> <199915.rc1015154591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199915#discussion_r1015384550
X-GitHub-Login: ck3d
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

I could remove this patch, because this issue was fixed upstream with a new release 0.10.3
