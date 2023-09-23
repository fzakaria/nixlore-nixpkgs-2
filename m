From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Appimage-run: Browser redirect for login not working
Date: Sat, 23 Sep 2023 18:01:49 +0000
Message-ID: <256864.c1732377178@nixpkgs.nixlore.dev>
In-Reply-To: <256864@nixpkgs.nixlore.dev>
References: <256864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256864#issuecomment-1732377178
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unsure, but I think the browser relies on desktop files to "open the link in app X", so can you check that the appimage created such a desktop file (presumably in ~/.local/share/applications), and that it is correct? Most probably it tries to execute the appimage without appimage-run. In this case you can edit it to fix it.
