From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: enable for aarch64
Date: Sun, 06 Sep 2020 03:31:24 +0000
Message-ID: <97262.rc484015974@nixpkgs.nixlore.dev>
In-Reply-To: <97262.patch.6668937f5705@nixpkgs.nixlore.dev>
References: <97262@nixpkgs.nixlore.dev> <97262.patch.6668937f5705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97262#discussion_r484015974
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/default.nix b/pkgs/shells/nushell/default.nix
> @@ -51,7 +51,7 @@ rustPlatform.buildRustPackage rec {
>      homepage = "https://www.nushell.sh/";
>      license = licenses.mit;
>      maintainers = with maintainers; [ filalex77 johntitor marsam ];
> -    platforms = [ "x86_64-linux" "i686-linux" "x86_64-darwin" ];
> +    platforms = [ "x86_64-linux" "i686-linux" "x86_64-darwin" "aarch64-linux" ];

I think we can assume it builds on all platforms
```suggestion
```
