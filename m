From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo: add patches for CVE-2022-36113 and CVE-2022-36114
Date: Mon, 19 Sep 2022 04:21:07 +0000
Message-ID: <191875.c1250553844@nixpkgs.nixlore.dev>
In-Reply-To: <191875@nixpkgs.nixlore.dev>
References: <191875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191875#issuecomment-1250553844
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://blog.rust-lang.org/2022/09/14/cargo-cves.html
> Rust 1.64, to be released on September 22nd, will include fixes for both of them.

TBH I don't see much point in merging this PR as we'll be removing the patches in a couple of days anyway. 

Could just add the patches on stable?
