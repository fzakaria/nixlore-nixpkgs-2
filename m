From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mednaffe: 0.9.1 -> 0.9.2
Date: Tue, 07 Dec 2021 15:54:20 +0000
Message-ID: <149374.c988055892@nixpkgs.nixlore.dev>
In-Reply-To: <149374@nixpkgs.nixlore.dev>
References: <149374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149374#issuecomment-988055892
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Runtime error when trying to open dialog to open a new rom:
> 
> ```
> [12:42:02] Starting Mednaffe 0.9.2
> 
> (mednaffe:3767106): GLib-GIO-ERROR **: 12:42:04.530: No GSettings schemas are installed on the system
> Trace/breakpoint trap (core dumped)
> ```
> 
> Also happen in `master`, but should be pretty easy to fix, so I will try.

Not sure what is happening here, it seems that the derivation is correct.

CC @AndersonTorres.
