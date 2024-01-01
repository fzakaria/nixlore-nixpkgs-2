From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] miru: init at 4.5.10
Date: Mon, 01 Jan 2024 01:04:53 +0000
Message-ID: <172872.rc1438945676@nixpkgs.nixlore.dev>
In-Reply-To: <172872.patch.a5949fddbae5@nixpkgs.nixlore.dev>
References: <172872@nixpkgs.nixlore.dev> <172872.patch.a5949fddbae5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172872#discussion_r1438945676
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/miru/package.nix b/pkgs/by-name/mi/miru/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +    platforms = [ "x86_64-linux" ];
> +    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
> +
> +    longDescription = ''
> +      A pure JS BitTorrent streaming environment, with a built-in list manager.
> +      Imagine qBit + Taiga + MPV, all in a single package, but streamed real-time.
> +      Completly ad free with no tracking/data collection.

```suggestion
      Completely ad free with no tracking/data collection.
```
