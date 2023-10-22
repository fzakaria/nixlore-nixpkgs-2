From: "javaonekenobi" <javaonekenobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pacemaker doesn't appear to be fully functional in general after restarting and ocf resources don't work
Date: Sun, 22 Oct 2023 21:47:28 +0000
Message-ID: <207891.c1774208023@nixpkgs.nixlore.dev>
In-Reply-To: <207891@nixpkgs.nixlore.dev>
References: <207891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207891#issuecomment-1774208023
X-GitHub-Login: javaonekenobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I'm trying to make it work on NixOS 23-11, though when pacemaker tries to start a service it complains about a missing awk. I noticed that, as stated above,  in ocf-binaries awk is not replaced with the full path. I tried to use an overlay to update to 4.13.0, but apparently it is ignoring the overlay, I'm probably doing something wrong, I'm still quite a noob with nix.
