From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installation Iso dropping into grub prompt on boot
Date: Thu, 20 May 2021 23:02:20 +0000
Message-ID: <123376.c845536943@nixpkgs.nixlore.dev>
In-Reply-To: <123376@nixpkgs.nixlore.dev>
References: <123376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123376#issuecomment-845536943
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have confirmed that reverting the patch in question solves the issue. If there isn't a fix we can apply from the grub project by the time we want to release 21.05 we can do that.
