From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix typos
Date: Sun, 18 Dec 2022 10:35:30 +0000
Message-ID: <206646.rc1051572789@nixpkgs.nixlore.dev>
In-Reply-To: <206646.patch.d48c2fd1ca35@nixpkgs.nixlore.dev>
References: <206646@nixpkgs.nixlore.dev> <206646.patch.d48c2fd1ca35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206646#discussion_r1051572789
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pgpkeyserver-lite.nix b/nixos/modules/services/web-apps/pgpkeyserver-lite.nix
> @@ -41,7 +41,7 @@ in
>          defaultText = literalExpression "head config.${sksOpt.hkpAddress}";
>          type = types.str;
>          description = lib.mdDoc ''
> -          Wich ip address the sks-keyserver is listening on.
> +          Which ip address the sks-keyserver is listening on.

```suggestion
          Which IP address the sks-keyserver is listening on.
```
