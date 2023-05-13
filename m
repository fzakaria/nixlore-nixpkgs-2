From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unit: 1.29.1 -> 1.30.0
Date: Sat, 13 May 2023 10:41:11 +0000
Message-ID: <231629.rc1192963321@nixpkgs.nixlore.dev>
In-Reply-To: <231629.patch.e5aa2e3b301c@nixpkgs.nixlore.dev>
References: <231629@nixpkgs.nixlore.dev> <231629.patch.e5aa2e3b301c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231629#discussion_r1192963321
X-GitHub-Login: JulienMalka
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

```suggestion
, withRuby_3_2 ? false, ruby_3_2
```
