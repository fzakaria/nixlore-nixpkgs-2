From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] proj: 8.2.1 -> 9.0.0
Date: Sun, 20 Mar 2022 11:56:07 +0000
Message-ID: <164879.c1073235053@nixpkgs.nixlore.dev>
In-Reply-To: <164879@nixpkgs.nixlore.dev>
References: <164879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164879#issuecomment-1073235053
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW many _many_ tests fail for proj 9 on nixos x86_64 for me. Many don't seem to be successfully loading the library at all: `/build/source/build/bin/test_tinshift: error while loading shared libraries: libproj.so.25: cannot open shared object file: No such file or directory`
