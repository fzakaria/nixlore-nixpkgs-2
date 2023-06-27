From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-23.05] cmake update
Date: Tue, 27 Jun 2023 05:48:22 +0000
Message-ID: <238508.c1608837542@nixpkgs.nixlore.dev>
In-Reply-To: <238508@nixpkgs.nixlore.dev>
References: <238508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238508#issuecomment-1608837542
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why the backport?  (and even immediately)  It's a nontrivial change.

For example, a few of our packages got broken by this, apparently due to some change around propagating C(++) standards.  We'll probably fix those built by hydra.nixos.org but what about people's development environments, etc.
