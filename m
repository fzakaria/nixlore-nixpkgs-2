From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackages/sass-embedded: init at 1.62.1
Date: Sat, 27 May 2023 01:06:31 +0000
Message-ID: <233655.rc1207541182@nixpkgs.nixlore.dev>
In-Reply-To: <233655.patch.39c3a17afdb2@nixpkgs.nixlore.dev>
References: <233655@nixpkgs.nixlore.dev> <233655.patch.39c3a17afdb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233655#discussion_r1207541182
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -697,6 +697,16 @@ in
>      buildFlags = [ "--disable-lto" ];
>    });
>  
> +  sass-embedded = attrs: {

If `attrs` is not being used inside the function, the convention on the functional gang is to use underscore, `_`.
