From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus-python not loading python-extension
Date: Mon, 31 Jan 2022 11:05:34 +0000
Message-ID: <126074.c1025620046@nixpkgs.nixlore.dev>
In-Reply-To: <126074@nixpkgs.nixlore.dev>
References: <126074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126074#issuecomment-1025620046
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you do not use GNOME, you might also need environment.pathsToLink so that environment.systemPackages creates a symlink.

this was exactly my problem. by adding this the extensions will get loaded. Thanks for your help.
