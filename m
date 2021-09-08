From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] difftastic: 0.6 -> 0.8
Date: Wed, 08 Sep 2021 04:42:22 +0000
Message-ID: <137050.rc704028412@nixpkgs.nixlore.dev>
In-Reply-To: <137050.rc703972770@nixpkgs.nixlore.dev>
References: <137050@nixpkgs.nixlore.dev> <137050.rc703972770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137050#discussion_r704028412
X-GitHub-Login: marsam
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

because `buildRustPackage` already defaults to Rust supported platforms, and reading difftastic code it doesn't seem to restrict its platforms https://github.com/NixOS/nixpkgs/blob/172edcb4268a1cbd0a1eeb683ee4090367aa2c77/pkgs/build-support/rust/default.nix#L152
