From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spot: doesn't remember user credentials
Date: Sun, 31 Jul 2022 10:34:09 +0000
Message-ID: <184195.c1200397020@nixpkgs.nixlore.dev>
In-Reply-To: <184195@nixpkgs.nixlore.dev>
References: <184195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184195#issuecomment-1200397020
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce this on GNOME. So perhaps `services.xserver.desktopManager.gnome` is providing something credential-y that `services.xserver.desktopManager.phosh` isn't.
