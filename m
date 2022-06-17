From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omnisharp-roslyn-mono: init at 1.37.17
Date: Fri, 17 Jun 2022 15:27:26 +0000
Message-ID: <177962.c1158985613@nixpkgs.nixlore.dev>
In-Reply-To: <177962@nixpkgs.nixlore.dev>
References: <177962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177962#issuecomment-1158985613
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My first concern with this is maintenance. If it's at all possible to share some of it with omnisharp-roslyn, that would be great. You'd probably need separate deps.nix, but most of the rest could probably be common.

Agreed, that would be nice

> That being said, I've been successfully using 1.38.2 on our Unity project for a while now. I've been using emacs omnisharp-mode, rather than LSP, but I don't see why that would matter. @elizagamedev what sort of problem were you having?

Dropping support for LSP sounds bad to me, LSP provides multiple features omnisharp-mode doesn't I think :(
Also, supporting LSP open doors for all other editors that have LSP support, not only Emacs 
(Emacs user with Unity here as well :) )
