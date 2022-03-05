From: "baronleonardo" <baronleonardo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cinnamon crashes and breaks when launching "Virtual keyboard"
Date: Sat, 05 Mar 2022 11:56:09 +0000
Message-ID: <101881.c1059750106@nixpkgs.nixlore.dev>
In-Reply-To: <101881@nixpkgs.nixlore.dev>
References: <101881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101881#issuecomment-1059750106
X-GitHub-Login: baronleonardo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran `strace cinnamon-screensaver` and I found that it is missing `caribou`, just install it and the bug will disappear.
I think this package is a must or we have a security-issue here
