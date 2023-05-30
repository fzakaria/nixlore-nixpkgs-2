From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] gnugrep: Fix build on Musl
Date: Tue, 30 May 2023 06:40:40 +0000
Message-ID: <234943.r1450172568@nixpkgs.nixlore.dev>
In-Reply-To: <234943@nixpkgs.nixlore.dev>
References: <234943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234943#pullrequestreview-1450172568
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This way it rebuilds on all platforms.  We could instead use `if .isMusl then foo else null;`
