From: "TethysSvensson" <TethysSvensson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] busybox: Fix 404 error by using git instead
Date: Sun, 13 Sep 2020 10:39:21 +0000
Message-ID: <97894.c691654331@nixpkgs.nixlore.dev>
In-Reply-To: <97894@nixpkgs.nixlore.dev>
References: <97894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97894#issuecomment-691654331
X-GitHub-Login: TethysSvensson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@prusnak Please take another look. I had to update `fetchgitlab/default.nix` as to support downloading from tags with `%` or `/` in them.
