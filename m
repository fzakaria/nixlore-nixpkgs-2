From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notary: 0.6.1 -> 0.7.0
Date: Mon, 16 May 2022 15:01:15 +0000
Message-ID: <173027.rc873836808@nixpkgs.nixlore.dev>
In-Reply-To: <173027.patch.87369473fa4d@nixpkgs.nixlore.dev>
References: <173027@nixpkgs.nixlore.dev> <173027.patch.87369473fa4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173027#discussion_r873836808
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/notary/default.nix b/pkgs/tools/security/notary/default.nix
> @@ -58,7 +48,7 @@ buildGoPackage rec {
>        integrity of the received content.
>      '';
>      license = licenses.asl20;
> -    homepage = "https://github.com/theupdateframework/notary";
> +    homepage = "https://github.com/notaryproject/notary";
>      maintainers = with maintainers; [ vdemeester ];
>      platforms = platforms.unix;

```suggestion
```

Probably best to leave this to `buildGoModule` unless it's narrower than `buildGoModule`
