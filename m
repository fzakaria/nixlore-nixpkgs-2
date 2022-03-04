From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Steam native remove
Date: Fri, 04 Mar 2022 23:46:26 +0000
Message-ID: <161997.c1059608912@nixpkgs.nixlore.dev>
In-Reply-To: <161997@nixpkgs.nixlore.dev>
References: <161997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161997#issuecomment-1059608912
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This broke Steam for me, it's now unable to locate its state dir.
> 
> Like the game directory? I was able to access my library fine

Sorry, missed your reply. It can't find the Steam directory:

    Couldn't find Steam content, did you move it?

My case is a bit special as my Steam directory is a symlink to somewhere else, that might be why?
