From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Telescope fzy native
Date: Sat, 09 Jan 2021 08:28:13 +0000
Message-ID: <106592.rc554309869@nixpkgs.nixlore.dev>
In-Reply-To: <106592.patch.977be54aecd4@nixpkgs.nixlore.dev>
References: <106592@nixpkgs.nixlore.dev> <106592.patch.977be54aecd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106592#discussion_r554309869
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -1,5 +1,5 @@
>  { lib, stdenv
> -, python, cmake, meson, vim, ruby
> +, python, gnumake, cmake, gcc, meson, vim, ruby

Is this really necessary? gcc and make are part of the stdenv
