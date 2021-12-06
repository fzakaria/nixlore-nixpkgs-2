From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-wayland: attribute 'gtk3' missing
Date: Mon, 06 Dec 2021 00:01:23 +0000
Message-ID: <141088.c986328145@nixpkgs.nixlore.dev>
In-Reply-To: <141088@nixpkgs.nixlore.dev>
References: <141088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141088#issuecomment-986328145
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! That was it. Because `system.stateVersion`'s default was 22.05 I assumed this was also the case for `home.stateVersion` but the default is 18.09.
