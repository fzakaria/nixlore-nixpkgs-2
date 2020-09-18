From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazygit: 0.22.1 -> 0.22.8
Date: Fri, 18 Sep 2020 16:49:43 +0000
Message-ID: <98213.rc491072604@nixpkgs.nixlore.dev>
In-Reply-To: <98213.patch.1655af5e1796@nixpkgs.nixlore.dev>
References: <98213@nixpkgs.nixlore.dev> <98213.patch.1655af5e1796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98213#discussion_r491072604
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/lazygit/default.nix b/pkgs/development/tools/lazygit/default.nix
> @@ -15,6 +11,11 @@ buildGoPackage rec {
>      sha256 = "1jq093nsfh7xqvsjvaad9wvqd3rjrpyp5fl8qxwbhaj3sxx19v7g";
>    };
>  
> +  vendorSha256 = null;

Sorry, I don't know about Go packagin in NixOS, but is this OK?
