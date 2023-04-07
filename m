From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.38.3 -> 1.38.4
Date: Fri, 07 Apr 2023 12:13:42 +0000
Message-ID: <225135.r1376142108@nixpkgs.nixlore.dev>
In-Reply-To: <225135@nixpkgs.nixlore.dev>
References: <225135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225135#pullrequestreview-1376142108
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for the update.

---

The 1.20.3 PR you linked to hasn't reached master yet

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/go/1.20.nix#L49

https://nixpk.gs/pr-tracker.html?pr=224714

This tailscale update in and of itself will do nothing to resolve the CVEs

I think we can probably keep the security tag on this for awareness but I just wanted to make the above clear.

---

I see no reason not to merge this update PR and backport it but if the goal is to fix the CVEs we will need to build tailscale on both channels with a fixed build of go.

Since 22.11 is on 1.19.6 it is probably easier to update that to 1.19.8 instead of 1.20.3 as that version is also fixed

For reference:

https://github.com/NixOS/nixpkgs/pull/220082
https://github.com/NixOS/nixpkgs/pull/224713

Reviewed-by: 06kellyjac <06kellyjac@users.noreply.github.com>
