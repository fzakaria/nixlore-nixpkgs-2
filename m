From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt5 applications broken on darwin
Date: Mon, 08 Aug 2022 02:17:54 +0000
Message-ID: <185615.c1207577980@nixpkgs.nixlore.dev>
In-Reply-To: <185615@nixpkgs.nixlore.dev>
References: <185615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185615#issuecomment-1207577980
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On force quitting the Wireshark it lets me open the "report to Apple window", from which I'm able to pick up some traces
https://gist.github.com/veprbl/3be95a6f0fa41a7b25f0dba0eb8c7c44
What is strange about those, is that it mentions OpenSCAD. Could be some clashing UUID somewhere. However I've tried removing OpenSCAD from my home-manager profile and logging in with a "Guest" user, and that did not resolve the issue.
