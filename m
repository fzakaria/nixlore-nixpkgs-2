From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [21.05] nss: 3.64 -> 3.68.1; nss_latest: 3.71 -> 3.73; xmlsec: 1.2.31 -> 1.2.32; nss_3_53: mark vulnerable
Date: Thu, 02 Dec 2021 00:33:41 +0000
Message-ID: <148225.c984183330@nixpkgs.nixlore.dev>
In-Reply-To: <148225@nixpkgs.nixlore.dev>
References: <148225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148225#issuecomment-984183330
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe target `staging-21.11` thinking ?

No.

> @thiagokokada I think this should go straight to master for the same reasons explained in #148219 (comment).

Closer, but still wrong.

This is targeted at `release-21.05` for similar reasons to #148219. Users are usually using `nixos-21.05`, so they are not directly affected by these rebuilds, but we also don't have to share rebuilds with other fixes queued in the staging branches..
