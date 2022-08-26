From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbfmt: 0.1.1 -> 0.1.4
Date: Fri, 26 Aug 2022 12:47:05 +0000
Message-ID: <188034.rc956006860@nixpkgs.nixlore.dev>
In-Reply-To: <188034.patch.57f8ec53c8ea@nixpkgs.nixlore.dev>
References: <188034@nixpkgs.nixlore.dev> <188034.patch.57f8ec53c8ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188034#discussion_r956006860
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cbfmt/default.nix b/pkgs/development/tools/cbfmt/default.nix
> @@ -22,5 +22,6 @@ rustPlatform.buildRustPackage rec {
>      homepage = "https://github.com/lukas-reineke/cbfmt";
>      license = licenses.mit;
>      maintainers = [ maintainers.stehessel ];
> +    platforms = platforms.all;

This is actually not useful - `rustPlatform.buildRustPackage` defaults to `rustc.meta.platforms`, which is `platforms.linux ++ platforms.darwin`

```suggestion
```
