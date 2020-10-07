From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wtf: 0.31.0 -> 0.32.0
Date: Wed, 07 Oct 2020 10:44:12 +0000
Message-ID: <98622.rc500913714@nixpkgs.nixlore.dev>
In-Reply-To: <98622.patch.fd04da154062@nixpkgs.nixlore.dev>
References: <98622@nixpkgs.nixlore.dev> <98622.patch.fd04da154062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98622#discussion_r500913714
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wtf/default.nix b/pkgs/applications/misc/wtf/default.nix
> @@ -37,5 +38,6 @@ buildGoModule rec {
>      license = licenses.mpl20;
>      maintainers = with maintainers; [ kalbasit ];
>      platforms = platforms.linux ++ platforms.darwin;
> +    broken = stdenv.isDarwin

```suggestion
    broken = stdenv.isDarwin;
```
Missing trailing semicolon
