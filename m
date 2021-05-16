From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openconnect-head: init at 2021-05-05
Date: Sun, 16 May 2021 17:17:46 +0000
Message-ID: <122617.rc633115261@nixpkgs.nixlore.dev>
In-Reply-To: <122617.rc631170145@nixpkgs.nixlore.dev>
References: <122617@nixpkgs.nixlore.dev> <122617.rc631170145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122617#discussion_r633115261
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openconnect/default.nix b/pkgs/tools/networking/openconnect/default.nix
> @@ -1,4 +1,19 @@
> [...]
> +, libxml2
> +, stoken
> +, zlib
> +, fetchgit
> +, darwin
> +, head ? false
> +  , fetchFromGitLab
> +  , autoreconfHook

Again, I use an indent as a cue that these dependencies as conditioned on `head == true`.
