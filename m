From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustBuildCrate: properly handle cargo env pragmas with spaces
Date: Thu, 03 Nov 2022 05:21:29 +0000
Message-ID: <199300.c1301651122@nixpkgs.nixlore.dev>
In-Reply-To: <199300@nixpkgs.nixlore.dev>
References: <199300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199300#issuecomment-1301651122
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, this breaks on multiple variables being present: I guess splitting on spaces is what made it work before. I'll fix the patch.

Aha, this patch actually prints empty line if nothing matches... Trying to figure out how to get it to work nicely while still producing escaped stuff...
