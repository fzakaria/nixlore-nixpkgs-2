From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: add patch for CVE-2021-3781
Date: Sat, 11 Sep 2021 03:35:55 +0000
Message-ID: <137343.c917330813@nixpkgs.nixlore.dev>
In-Reply-To: <137343@nixpkgs.nixlore.dev>
References: <137343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137343#issuecomment-917330813
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure, can we use `fetchpatch` in this case (https://git.ghostscript.com/?p=ghostpdl.git;a=patch;h=a9bd3dec9fde)? Also not sure if we should target this to `master` (as this is a security fix but also a mass rebuild).
