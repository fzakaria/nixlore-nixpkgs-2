From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: create a graphical configuration module which is enabled when wayland and or xserver is enabled
Date: Tue, 16 Nov 2021 21:54:51 +0000
Message-ID: <139984.c970712911@nixpkgs.nixlore.dev>
In-Reply-To: <139984@nixpkgs.nixlore.dev>
References: <139984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139984#issuecomment-970712911
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

from #102542 
> adding the services.displayServer namespace which would include xorg and wayland, so that services.displayServer.wayland.enable = true; would enable all required services that need to be enabled in order to make wayland work for example

wayland isn't a display service but a protocol
