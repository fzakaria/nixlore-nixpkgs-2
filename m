From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] circumflex: init at 2.6
Date: Mon, 17 Oct 2022 10:34:21 +0000
Message-ID: <196149.rc996895295@nixpkgs.nixlore.dev>
In-Reply-To: <196149.patch.fba19d0290ca@nixpkgs.nixlore.dev>
References: <196149@nixpkgs.nixlore.dev> <196149.patch.fba19d0290ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196149#discussion_r996895295
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/circumflex/default.nix b/pkgs/applications/networking/circumflex/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-rF1Hu4Pf9AF2MTx4GAPmzSn0M38uTxPS1bsAkO23SdI=";
> +
> +  buildInputs = [ less ];
> +
> +  meta = with lib; {
> +    description = "a command line tool for browsing Hacker News in your terminal";

```suggestion
    description = "A command line tool for browsing Hacker News in your terminal";
```
