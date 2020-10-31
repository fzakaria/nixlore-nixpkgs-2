From: "evalexpr" <evalexpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3status-rust: 0.14.1 -> 0.14.2
Date: Sat, 31 Oct 2020 10:38:44 +0000
Message-ID: <102199.rc515483163@nixpkgs.nixlore.dev>
In-Reply-To: <102199.rc515438939@nixpkgs.nixlore.dev>
References: <102199@nixpkgs.nixlore.dev> <102199.rc515438939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102199#discussion_r515483163
X-GitHub-Login: evalexpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/status-rust.nix b/pkgs/applications/window-managers/i3/status-rust.nix
> @@ -2,16 +2,16 @@
> [...]
> -  version = "0.14.1";
> +  version = "0.14.2";
>  
>    src = fetchFromGitHub {
>      owner = "greshake";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "11qhzjml04njhfa033v98m4yd522zj91s6ffvrm0m6sk7m0wyjsc";

I agree, have switched it over to using the base32 version
