From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libplacebo: use upstreamed patch
Date: Fri, 08 Jan 2021 20:40:49 +0000
Message-ID: <108730.c756988110@nixpkgs.nixlore.dev>
In-Reply-To: <108730@nixpkgs.nixlore.dev>
References: <108730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108730#issuecomment-756988110
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I understood the policy was to upstream patches and not have them live in nixpkgs tree as much as possible. But I could be wrong :)

Yes, we try to upstream the patches to drop them after the next release / try to keep our downstream patches to a minimum. But if they're already in Nixpkgs I don't think there's any reason/recommendation to switch to fetchurl (that only makes sense if the patch was upstreamed in advance to link to the source and make the patch easier to verify; and for large patches to avoid bloating Nixpkgs). But tbh this is just how I view/perceive it so I could be wrong (but I hope it makes sense anyway).

But since it seems like upstream might indeed want the patch to be backwards compatible we could switch to it once the MR is merged (e.g. for the unlikely case the the gslang update gets reverted in Nixpkgs). Feel free to update this PR or ping me once the MR is merged or to close this PR.
