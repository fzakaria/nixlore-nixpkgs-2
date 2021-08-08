From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtv: drop package
Date: Sun, 08 Aug 2021 10:12:57 +0000
Message-ID: <133085.rc684750148@nixpkgs.nixlore.dev>
In-Reply-To: <133085.patch.559bbc73e69b@nixpkgs.nixlore.dev>
References: <133085@nixpkgs.nixlore.dev> <133085.patch.559bbc73e69b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133085#discussion_r684750148
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -709,6 +709,7 @@ mapAliases ({
>    redkite = throw "redkite was archived by upstream"; # added 2021-04-12
>    rkt = throw "rkt was archived by upstream"; # added 2020-05-16
>    rpiboot-unstable = rpiboot; # added 2021-07-30
> +  rtv = throw "rtv was archived by upstream, use tuir instead"; # added 2021-08-08

```suggestion
  rtv = throw "rtv was archived by upstream. Consider using tuir, an actively maintained fork"; # added 2021-08-08
```
