From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-tools: remove dependency on wireguard-go
Date: Fri, 04 Mar 2022 22:02:56 +0000
Message-ID: <160951.c1059563479@nixpkgs.nixlore.dev>
In-Reply-To: <160951@nixpkgs.nixlore.dev>
References: <160951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160951#issuecomment-1059563479
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> note the [WireGuard website](https://www.wireguard.com/install/#nix-on-darwin-userspace-go-tools) currently suggests installing `wireguard-tools` for Darwin.

That is recommended that for *all* nixpkgs-based users, not just Darwin; the instructions aren't wrong, they're just incomplete.  They should read something like:

```
nix-env -iA nixpkgs.wireguard-tools nixpkgs.wireguard-go
```

> In any case, if this gets merged the WireGuard website should be updated accordingly (cc @zx2c4) to mention both packages.

I agree.  Note that the wireguard website can be updated *before* this merges -- the extra package installation will not hurt Darwin users.  So the website update should probably happen sooner rather than later.

> I don't run Darwin myself

Me neither, so we should probably get somebody with a Mac to sanity-check this.
