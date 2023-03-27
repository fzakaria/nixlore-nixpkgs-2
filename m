From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gupnp_1_6: support cross compilation
Date: Mon, 27 Mar 2023 00:20:57 +0000
Message-ID: <221308.c1484290340@nixpkgs.nixlore.dev>
In-Reply-To: <221308@nixpkgs.nixlore.dev>
References: <221308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221308#issuecomment-1484290340
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

opened upstream PRs and fixed this changset to use `fetchpatch` against those instead of ad-hoc patching. rebased against staging. i think i addressed everything?

- <https://gitlab.gnome.org/GNOME/gssdp/-/merge_requests/11>
- <https://gitlab.gnome.org/GNOME/gupnp/-/merge_requests/32>

@Artturin i'm not sure if you intended to close this as part of your comment above (you commented _without_ closing). if you want that, just cherry-pick the `fetchpatch` stuff into your PR & close this one. but since that one's in draft makes more sense to merge this one IMO.
