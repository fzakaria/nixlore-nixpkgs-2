From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/security/wrappers: simplifications and a fix for #98863
Date: Tue, 15 Nov 2022 12:22:48 +0000
Message-ID: <199599.c1315237711@nixpkgs.nixlore.dev>
In-Reply-To: <199599@nixpkgs.nixlore.dev>
References: <199599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199599#issuecomment-1315237711
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we have quite a few optional setuid wrappers even in NixOS options, so needing to fetch GCC for them is still a regression. Of course, for my system I need GCC anyway…

However there are regression on both sides: Your regression is about disk space, the other one about correctness (see the assertions that make the wrappers crash in some circumstances).
