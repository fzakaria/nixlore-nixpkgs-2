From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.angr: 9.0.9297 -> 9.0.9355
Date: Wed, 04 Aug 2021 19:44:33 +0000
Message-ID: <132579.c892925588@nixpkgs.nixlore.dev>
In-Reply-To: <132579@nixpkgs.nixlore.dev>
References: <132579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132579#issuecomment-892925588
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like only failing for aarch64?

One of the dependencies doesn't support aarch64. Thus, down the line the builds for aarch64 will fail.
