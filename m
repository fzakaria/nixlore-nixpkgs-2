From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-22.11] kernel updates
Date: Sat, 14 Jan 2023 08:34:34 +0000
Message-ID: <210347.c1382691898@nixpkgs.nixlore.dev>
In-Reply-To: <210347@nixpkgs.nixlore.dev>
References: <210347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210347#issuecomment-1382691898
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect it's bad for 6.0, as 6.0.19 was already released as EOL, and based on recency of some posts (and a glance into changelog) I don't expect it's fixed in there.

I think I recently saw some test regression on Hydra that mentioned expecting and not getting EADDRINUSE.
