From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] uthenticode: 1.0.9 -> 2.0.0
Date: Sun, 24 Sep 2023 10:47:22 +0000
Message-ID: <256784.c1732543216@nixpkgs.nixlore.dev>
In-Reply-To: <256784@nixpkgs.nixlore.dev>
References: <256784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256784#issuecomment-1732543216
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking closer at it, simply patching CVE-2023-39969 would reintroduce a bug from 1.0.8 that produced wrong hashes, which would be a weird thing for us to do.

Might be best to bite the bullet and bump.
