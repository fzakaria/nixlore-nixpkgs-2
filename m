From: "amiryal" <amiryal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackages/sass-embedded: init at 1.62.1
Date: Fri, 18 Oct 2024 07:11:15 +0000
Message-ID: <233655.rc1805989592@nixpkgs.nixlore.dev>
In-Reply-To: <233655.patch.39c3a17afdb2@nixpkgs.nixlore.dev>
References: <233655@nixpkgs.nixlore.dev> <233655.patch.39c3a17afdb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233655#discussion_r1805989592
X-GitHub-Login: amiryal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -697,6 +697,16 @@ in
>      buildFlags = [ "--disable-lto" ];
>    });
>  
> +  sass-embedded = _attrs: {

@AndersonTorres Re: https://github.com/NixOS/nixpkgs/pull/233655#discussion_r1207541182:
Hm… but throughout the rest of the same file (and throughout the rest of nixpkgs, AFAIK) this convention is not held. I would suggest to align with the prevailing custom and revert it back to `attrs` (no underscore).
