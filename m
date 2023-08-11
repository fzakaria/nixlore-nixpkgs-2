From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eid-mw: fix build by restoring p11-kit module installation path
Date: Fri, 11 Aug 2023 05:05:15 +0000
Message-ID: <248103.c1674216204@nixpkgs.nixlore.dev>
In-Reply-To: <248103@nixpkgs.nixlore.dev>
References: <248103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248103#issuecomment-1674216204
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It can't be moved to postPatch, autoreconfHook has to run first.
