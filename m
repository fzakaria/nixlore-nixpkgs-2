From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [20.09]: Jellyfin 10.7.1 backport
Date: Sun, 30 May 2021 09:40:41 +0000
Message-ID: <120523.c850971084@nixpkgs.nixlore.dev>
In-Reply-To: <120523@nixpkgs.nixlore.dev>
References: <120523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120523#issuecomment-850971084
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated Jellyfin version to 10.7.5 due to https://github.com/jellyfin/jellyfin/security/advisories/GHSA-rgjw-4fwc-9v96.

I couldn't cherry-pick #120344 due to what I think are changes in node2nix, so the commit `jellyfin: 10.7.1 -> 10.7.5` is *not* a backport. I backported the enhanced test for some further guarantees.

This fixes also #124643
