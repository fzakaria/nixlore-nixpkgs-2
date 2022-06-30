From: "AndrewKvalheim" <AndrewKvalheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop: failure to create tray icon
Date: Thu, 30 Jun 2022 14:51:48 +0000
Message-ID: <178892.c1171320436@nixpkgs.nixlore.dev>
In-Reply-To: <178892@nixpkgs.nixlore.dev>
References: <178892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178892#issuecomment-1171320436
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @teutat3s. I got bogged down trying to create a test for this.

`--use-tray-icon` works fine in the existing X11+IceWM test so I’ve been trying to add a Wayland+Waybar one to cover this case.
