From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hotspot: add rust demangling support (merge with next hotspot release)
Date: Sun, 15 Aug 2021 00:42:17 +0000
Message-ID: <133655.rc689009750@nixpkgs.nixlore.dev>
In-Reply-To: <133655.patch.cd9582b57588@nixpkgs.nixlore.dev>
References: <133655@nixpkgs.nixlore.dev> <133655.patch.cd9582b57588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133655#discussion_r689009750
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/hotspot/default.nix b/pkgs/development/tools/analysis/hotspot/default.nix
> @@ -48,6 +58,9 @@ mkDerivation rec {
>    # So we need to fake their existence here.
>    postPatch = ''
>      mkdir -p 3rdparty/perfparser/.git
> +    mkdir -p 3rdparty/PrefixTickLabels/.git

```suggestion
    mkdir -p 3rdparty/{perfparser,PrefixTickLabels}/.git
```
