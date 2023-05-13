From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unit: 1.29.1 -> 1.30.0
Date: Sat, 13 May 2023 10:54:16 +0000
Message-ID: <231629.rc1192964519@nixpkgs.nixlore.dev>
In-Reply-To: <231629.rc1192963321@nixpkgs.nixlore.dev>
References: <231629@nixpkgs.nixlore.dev> <231629.rc1192963321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231629#discussion_r1192964519
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/unit/default.nix b/pkgs/servers/http/unit/default.nix
> @@ -6,9 +6,9 @@
>  , withPerl534 ? false, perl534
>  , withPerl536 ? true, perl536
>  , withPerldevel ? false, perldevel
> -, withRuby_2_7 ? true, ruby_2_7
>  , withRuby_3_0 ? false, ruby_3_0
> -, withRuby_3_1 ? false, ruby_3_1
> +, withRuby_3_1 ? true, ruby_3_1
> +, withRuby_3_1 ? false, ruby_3_2

Thanks, fixed.
