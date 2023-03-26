From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildLuaPackage: throw instead of marking as broken package
Date: Sun, 26 Mar 2023 15:56:52 +0000
Message-ID: <219846.c1484140549@nixpkgs.nixlore.dev>
In-Reply-To: <219846@nixpkgs.nixlore.dev>
References: <219846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219846#issuecomment-1484140549
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems like it is working as "intended" aka there are per-lua version rockspecs https://luarocks.org/modules/daurnimator/cqueues .
We currently package this rockspec:
https://luarocks.org/modules/daurnimator/cqueues/20200726.52-0 which enforces lua5.2 . 

Either we package the 51 version or we add an override ?
