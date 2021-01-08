From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libplacebo: use upstreamed patch
Date: Fri, 08 Jan 2021 17:43:26 +0000
Message-ID: <108730.c756901795@nixpkgs.nixlore.dev>
In-Reply-To: <108730@nixpkgs.nixlore.dev>
References: <108730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108730#issuecomment-756901795
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't see the advantage here tbh. Currently the commit is not yet merged into the upstream repository and that commit is likely GCed when/if you delete your branch (for the upstream MR).
> 
> In case upstream requests any changes (e.g. to make it work with older glslang versions as well) we could switch to the newer upstreamed patch but else this only documents it a bit better until the next release (but I guess we can also merge it for that reason if you want - should wait until the MR is merged though).

I understood the policy was to upstream patches and not have them live in nixpkgs tree as much as possible. But I could be wrong :)
