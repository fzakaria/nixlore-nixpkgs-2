From: "Dulanjala007" <Dulanjala007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] genymotion: 2.8.0 -> 3.2.1
Date: Mon, 08 Nov 2021 14:22:05 +0000
Message-ID: <133050.c963209122@nixpkgs.nixlore.dev>
In-Reply-To: <133050@nixpkgs.nixlore.dev>
References: <133050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133050#issuecomment-963209122
X-GitHub-Login: Dulanjala007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but if it worked for you the way you did it then this pr should work too ( it launches for me but i dont have virtualbox)

i added this pull as a flake input and added to nixpkgs via overlays, installed correctly.
but there's an issue with the virtualbox, saying :- Xlib:  extension "NV-GLX" missing on display ":0"  
there was many conflicts in opengl version and other .so files

so I added the virtualbox from the same repo of the pull to the overlays, and rebuild the system,
so the virtualbox also updated
there was so many changes to system, after a restart..

Genymotion works with no issues, emulator start correctly  :smile:
