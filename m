From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitlab: 13.6.0 -> 13.6.1
Date: Tue, 24 Nov 2020 11:17:27 +0000
Message-ID: <104689.c732848314@nixpkgs.nixlore.dev>
In-Reply-To: <104689@nixpkgs.nixlore.dev>
References: <104689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104689#issuecomment-732848314
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem ajs outlined comes from the lack of `GOFLAGS = "-tags=static,system_libgit2";` in the gitaly package. Which in turn leads to missing native deps that have to be added.
