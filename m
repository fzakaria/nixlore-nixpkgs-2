From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_14: 14.0.0-rc2 -> 14.0.0-rc4
Date: Sun, 13 Mar 2022 18:00:24 +0000
Message-ID: <163996.r908169266@nixpkgs.nixlore.dev>
In-Reply-To: <163996@nixpkgs.nixlore.dev>
References: <163996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163996#pullrequestreview-908169266
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

* Changes for update script LGTM, seem to work.  If we prefer SRI hashes can maybe plumb through `nix hash to-sri --type sha256 $hash` for SRI equivalent, but I don't see the need.
* Ran update script as modified and result checks out, and checked hash just to be sure :+1:.

Building what I can (some broken, as we've been working on fixing) presently, but so far so good! :+1:.

The only in-tree user AFAIK is `chromium`, not sure builders will build those without timing out.  Something to check or at least monitor hydra for ...

Reviewed-by: dtzWill <dtzWill@users.noreply.github.com>
