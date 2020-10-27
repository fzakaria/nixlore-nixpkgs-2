From: "dpaetzel" <dpaetzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Teamviewer never connects to its servers
Date: Tue, 27 Oct 2020 08:32:14 +0000
Message-ID: <96633.c717076719@nixpkgs.nixlore.dev>
In-Reply-To: <96633@nixpkgs.nixlore.dev>
References: <96633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96633#issuecomment-717076719
X-GitHub-Login: dpaetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I observe the same problem (“Not ready. Please check your connection”) even with `services.teamviewer.enable = true` and a full reboot (and ensuring that the service is really running). Upon entering a partner ID (in the text field at the top right, the text field under Control Remote Computer can't be focused) and pressing enter, the status line first says “Connecting to partner…” and after a few seconds switches to “Connecting …” where it will hang indefinitely. Any suggestions regarding what I may have missed?
