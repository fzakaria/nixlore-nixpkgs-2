From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nushellPlugins: fixes
Date: Wed, 04 Oct 2023 11:02:05 +0000
Message-ID: <258961.c1746642545@nixpkgs.nixlore.dev>
In-Reply-To: <258961@nixpkgs.nixlore.dev>
References: <258961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258961#issuecomment-1746642545
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, thanks a lot for coming around !

The problem with inheriting source and version is that when nushell gets updated, then the update script thinks the plugins are up to date and doesnt run.

I had it like that originally but ended up leaving the version hard coded.

Did you find a way around that ?
