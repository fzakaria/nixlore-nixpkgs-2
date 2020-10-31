From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3status-rust: 0.14.1 -> 0.14.2
Date: Sat, 31 Oct 2020 10:48:33 +0000
Message-ID: <102199.rc515483953@nixpkgs.nixlore.dev>
In-Reply-To: <102199.rc515438939@nixpkgs.nixlore.dev>
References: <102199@nixpkgs.nixlore.dev> <102199.rc515438939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102199#discussion_r515483953
X-GitHub-Login: Ma27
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

FYI in the long term it's planned to switch to those SRI hashes and they are already provided by default on e.g. `nixUnstable`. However those are interchangeable atm and it's fine to use whatever format Nix suggests, I just don't think that it's relevant to make such a change request part of a review :) 

That said, I'm currently building/testing it locally and will merge if everything seems fine.
