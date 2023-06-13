From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rav1e: fix build with updated Darwin stdenv
Date: Tue, 13 Jun 2023 16:45:52 +0000
Message-ID: <234868.c1589677923@nixpkgs.nixlore.dev>
In-Reply-To: <234868@nixpkgs.nixlore.dev>
References: <234868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234868#issuecomment-1589677923
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a build running against my clang 16 branch. If it fails there, I’ll try to find an override that properly includes `llvm-strip`, so you can test.
