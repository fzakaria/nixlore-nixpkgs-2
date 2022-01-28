From: "fabianx-ai" <fabianx-ai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add 9p virtfs support on Darwin
Date: Fri, 28 Jan 2022 18:59:31 +0000
Message-ID: <122420.c1024517548@nixpkgs.nixlore.dev>
In-Reply-To: <122420@nixpkgs.nixlore.dev>
References: <122420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-1024517548
X-GitHub-Login: fabianx-ai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Clarifying question -- where did you come down on this in the end? I haven't made any additional changes based on this comment beyond what was in your patch underneath. @LionsAd

This was all superseded when I did more research and can be ignored - I first thought it was freeing the directory pointer in between calls, but that is not the case, so this is fine.
