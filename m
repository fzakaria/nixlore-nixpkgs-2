From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discourage/prohibit inheriting from package sets in callPackage
Date: Sun, 15 Jan 2023 16:36:57 +0000
Message-ID: <204303.c1383195219@nixpkgs.nixlore.dev>
In-Reply-To: <204303@nixpkgs.nixlore.dev>
References: <204303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204303#issuecomment-1383195219
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We already do that for a lot of things that require apple sdk 11.0 but are not specific to darwin, search `darwin.apple_sdk_11_0.callPackage`
> 

And this is the problem I am pointing out.


> How do we know wait the attribute names of the packages are supposed to be, and how does it differ from the current `callPackage` exactly?

How do I know what callPackage to use, after all?
The one exposed in the top-level?
The one buried on Darwin toolchain - after two indirections?

Or, in the foreseeable future when Nix/Nixpkgs tools cover other OSes, the one buried on BSD, after God knows how much indirection?
