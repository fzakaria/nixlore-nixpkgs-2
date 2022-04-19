From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate to -fno-common
Date: Tue, 19 Apr 2022 18:56:37 +0000
Message-ID: <110571.c1102981550@nixpkgs.nixlore.dev>
In-Reply-To: <110571@nixpkgs.nixlore.dev>
References: <110571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110571#issuecomment-1102981550
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I understand `clang-11+` does default to `-fno-common` in fresh versions as well and `nixpkgs` does not change the default. I usually use it as an immediate justification for `-fno-common` fixes in `nixpkgs` ( https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+fix+fno-common+toolchain ).
