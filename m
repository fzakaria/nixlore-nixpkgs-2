From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/noXlibs breaks gtk2 / gtk3 / gtk4
Date: Tue, 09 Apr 2024 09:33:00 +0000
Message-ID: <135810.c2044563031@nixpkgs.nixlore.dev>
In-Reply-To: <135810@nixpkgs.nixlore.dev>
References: <135810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135810#issuecomment-2044563031
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are mixed different problems into this issue, hence I am closing it to untangle them.

That GTK is not working without x11 or on a headless system, is acceptable in my opinion as it is a pure GUI library and already disabled in multiple places in noXlibs.

That the openjdk bootstrapping breaks with it, is unrelated to the original issue and I would suggest to just booststrap without GUI which would also speed the build process up.

Also the build-vm comment above this one is probably a totally separate issue not belonging into this one.
