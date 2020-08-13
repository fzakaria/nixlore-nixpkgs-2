From: "DIzFer" <DIzFer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: broken python27Packages.urwid 2.1.1
Date: Thu, 13 Aug 2020 14:25:07 +0000
Message-ID: <94684.c673510126@nixpkgs.nixlore.dev>
In-Reply-To: <94684@nixpkgs.nixlore.dev>
References: <94684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94684#issuecomment-673510126
X-GitHub-Login: DIzFer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To my own dismay, this was circumvented in my system by disabling tests. However, again, in my system, the only reason I needed python2Packages.urwid was because targetcli is hard set to build with python2. It would probably make sense to switch whatever made you hit this issue to py3 too.
