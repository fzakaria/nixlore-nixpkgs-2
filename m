From: "jonknapp" <jonknapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackages.fast_excel: add initial support
Date: Thu, 05 Jan 2023 17:55:17 +0000
Message-ID: <209186.rc1062742271@nixpkgs.nixlore.dev>
In-Reply-To: <209186.rc1062707879@nixpkgs.nixlore.dev>
References: <209186@nixpkgs.nixlore.dev> <209186.rc1062707879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209186#discussion_r1062742271
X-GitHub-Login: jonknapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -161,6 +161,10 @@ in
>    exiv2 = attrs: {
>      buildFlags = [ "--with-exiv2-lib=${exiv2}/lib" "--with-exiv2-include=${exiv2.dev}/include" ];
>    };
> +

Sorry about that; that's what I get for editing through the online editor :)
