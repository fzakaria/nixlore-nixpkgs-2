From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: deduplicate top-level expressions
Date: Sat, 15 Jul 2023 09:17:26 +0000
Message-ID: <243607.c1636717959@nixpkgs.nixlore.dev>
In-Reply-To: <243607@nixpkgs.nixlore.dev>
References: <243607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243607#issuecomment-1636717959
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OfBorg reports one rebuild; should be zero.  Investigating.

Fixed.  Had forgotten to check `pkgsCross`.
