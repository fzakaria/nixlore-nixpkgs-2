From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xmonad: adjust to reflect v0.17.0 update of xmonad
Date: Thu, 19 May 2022 15:03:59 +0000
Message-ID: <173623.rc877184648@nixpkgs.nixlore.dev>
In-Reply-To: <173623.patch.065085b34063@nixpkgs.nixlore.dev>
References: <173623@nixpkgs.nixlore.dev> <173623.patch.065085b34063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173623#discussion_r877184648
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
> @@ -163,6 +163,10 @@ In addition to numerous new and upgraded packages, this release has the followin
>    `useLLVM`. So instead of `(ghc.withPackages (p: [])).override { withLLVM = true; }`,
>    one needs to use `(ghc.withPackages.override { useLLVM = true; }) (p: [])`.
>  
> +- The update of the haskell package set brings with it a new version of the `xmonad`
> +  module, which will break your configuration if you use `lauch` as entrypoint. The

```suggestion
  module, which will break your configuration if you use `launch` as entrypoint. The
```
