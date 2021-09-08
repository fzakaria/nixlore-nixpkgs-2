From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] difftastic: 0.6 -> 0.8
Date: Wed, 08 Sep 2021 02:13:57 +0000
Message-ID: <137050.rc703972770@nixpkgs.nixlore.dev>
In-Reply-To: <137050.patch.f4c654f24030@nixpkgs.nixlore.dev>
References: <137050@nixpkgs.nixlore.dev> <137050.patch.f4c654f24030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137050#discussion_r703972770
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/difftastic/default.nix b/pkgs/tools/text/difftastic/default.nix
> @@ -2,22 +2,22 @@
> [...]
>  
>    meta = with lib; {
>      description = "A syntax-aware diff";
>      homepage = "https://github.com/Wilfred/difftastic";
> +    changelog = "https://github.com/Wilfred/difftastic/raw/${version}/CHANGELOG.md";
>      license = licenses.mit;
>      maintainers = with maintainers; [ ethancedwards8 ];
> -    platforms = platforms.unix;

Why?
