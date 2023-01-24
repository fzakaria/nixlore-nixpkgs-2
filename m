From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/no-x-libs: add qtbase
Date: Tue, 24 Jan 2023 19:59:05 +0000
Message-ID: <212460.c1402531168@nixpkgs.nixlore.dev>
In-Reply-To: <212460@nixpkgs.nixlore.dev>
References: <212460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212460#issuecomment-1402531168
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think I understand now, but even with your PR there are still X11 dependencies?

I don't know how to remove these libraries from the dependencies. Probably `murmur` uses them to display an icon in the tray. But this is not required on the remote server.
