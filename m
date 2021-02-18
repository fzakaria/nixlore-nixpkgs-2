From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_11: 11.0.1 -> 11.1.0
Date: Thu, 18 Feb 2021 01:49:11 +0000
Message-ID: <110631.c780980307@nixpkgs.nixlore.dev>
In-Reply-To: <110631@nixpkgs.nixlore.dev>
References: <110631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110631#issuecomment-780980307
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg eval

🤔 
```
Automatic merge went well; stopped before committing as requested
error: --- TypeError ------------------------------------------------------------------------------------------------------------------------------------------------------------------- nixat: (12:35) in file: /nix/store/lhz31hg5xsz65acfi2a47kv05gyd36dx-nixpkgs-review/lib/python3.8/site-packages/nixpkgs_review/nix/evalAttrs.nix

    11|     pkg = lib.attrByPath attrPath null pkgs;
    12|     maybePath = builtins.tryEval "${pkg}";
      |                                   ^
    13|   in rec {

cannot coerce a set to a string
```
