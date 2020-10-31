From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3status-rust: 0.14.1 -> 0.14.2
Date: Sat, 31 Oct 2020 01:22:10 +0000
Message-ID: <102199.rc515438939@nixpkgs.nixlore.dev>
In-Reply-To: <102199.patch.d7ea51895813@nixpkgs.nixlore.dev>
References: <102199@nixpkgs.nixlore.dev> <102199.patch.d7ea51895813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102199#discussion_r515438939
X-GitHub-Login: SuperSandro2000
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

I prefer this one because it can be easier copied with one click and has better syntax highlighting in vim. Also nix-build shows me that if it is wrong.
