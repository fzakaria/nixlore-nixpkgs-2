From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ugly font rendering in GTK apps when using xdg-desktop-portal
Date: Sat, 09 Jan 2021 15:54:05 +0000
Message-ID: <108855.c757326248@nixpkgs.nixlore.dev>
In-Reply-To: <108855@nixpkgs.nixlore.dev>
References: <108855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108855#issuecomment-757326248
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking a look! I can confirm after adding the gtk portal, fiddling around and making sure all of the services are running, I get proper font rendering :tada: 
On my 'real' setup I use the home-manager sway module, so that takes care of the `systemctl --user import-environment` for me. I am now trying to figure out what `wantedBy` and `after` settings I need for each service to make it not crash.
