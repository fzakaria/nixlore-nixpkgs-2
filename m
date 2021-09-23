From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] glibc: 2.33-108 -> 2.34-115
Date: Thu, 23 Sep 2021 22:18:51 +0000
Message-ID: <133431.c926205151@nixpkgs.nixlore.dev>
In-Reply-To: <133431@nixpkgs.nixlore.dev>
References: <133431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133431#issuecomment-926205151
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cleaned up the history a bit to keep it bisectable to a certain degree and fixed the gdb 11 regression that was introduced with the latest staging rebase and used that chance to bump glibc to patch-level 9.

@vcunat would you mind stopping all pending builds in https://hydra.nixos.org/eval/1706506 and start a new eval? :)
