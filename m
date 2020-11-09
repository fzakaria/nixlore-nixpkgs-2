From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: rewrite using fhs-user-env approach
Date: Mon, 09 Nov 2020 09:39:44 +0000
Message-ID: <103156.c723893911@nixpkgs.nixlore.dev>
In-Reply-To: <103156@nixpkgs.nixlore.dev>
References: <103156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103156#issuecomment-723893911
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi and thanks for working on this!
> 
> I think maybe it would be safer to just issue an error and exit if there is a previous TBB in a users' $HOME rather than nuking it.
> 

^^ I implemented this approach, does seem safer.

One issue currently is that it crashes with something glib / gtk related when opening / saving a file.
