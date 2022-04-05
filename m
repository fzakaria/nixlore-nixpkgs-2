From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: 1.2.11 -> 1.2.12 (security, CVE-2018-25032)
Date: Tue, 05 Apr 2022 10:48:00 +0000
Message-ID: <166451.c1088549819@nixpkgs.nixlore.dev>
In-Reply-To: <166451@nixpkgs.nixlore.dev>
References: <166451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166451#issuecomment-1088549819
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well the root cause might be similar to PyPy

- [x] `pypy3` fails to find zlib. Example on staging-next: https://hydra.nixos.org/build/172082854 #167115
