From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi: remove jre override, use jre_headless
Date: Thu, 01 Oct 2020 13:02:36 +0000
Message-ID: <99255.c702119057@nixpkgs.nixlore.dev>
In-Reply-To: <99255@nixpkgs.nixlore.dev>
References: <99255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99255#issuecomment-702119057
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think `java` is used for much in `kodi`. I think it is just `bluray` support maybe... a quick search says:

https://forums.gentoo.org/viewtopic-t-1089736-start-0.html
> Kodi only uses Java at build time to generate some files. It does not use it at runtime. I understand that, but something else might use it if it detects it, browsers etc.

I'm not too concerned about the bump :man_shrugging:

Maybe @peterhoeg would like to comment.
