From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cryptol: remove
Date: Sat, 22 Aug 2020 06:32:43 +0000
Message-ID: <95948.rc475054254@nixpkgs.nixlore.dev>
In-Reply-To: <95948.patch.4c76172ff4da@nixpkgs.nixlore.dev>
References: <95948@nixpkgs.nixlore.dev> <95948.patch.4c76172ff4da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95948#discussion_r475054254
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -87,6 +87,7 @@ mapAliases ({
>    coprthr = throw "coprthr has been removed."; # added 2019-12-08
>    corebird = throw "deprecated 2019-10-02: See https://www.patreon.com/posts/corebirds-future-18921328. Please use Cawbird as replacement.";
>    coredumper = throw "coredumper has been removed: Abandoned by upstream."; # added 2019-11-16
> +  cryptol = throw "cryptol was remove fro prolonged broken build"; # added 2020-08-21

```suggestion
  cryptol = throw "cryptol was remove for prolonged broken build"; # added 2020-08-21
```

Typo ;).
