From: "woojiq" <woojiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hardware acceleration not working on chromium based browsers
Date: Sat, 16 Sep 2023 19:37:02 +0000
Message-ID: <249152.c1722300841@nixpkgs.nixlore.dev>
In-Reply-To: <249152@nixpkgs.nixlore.dev>
References: <249152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249152#issuecomment-1722300841
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this problem too, but it behaves very strangely. Sometimes when I turn on my laptop, chrome has hardware acceleration, but sometimes it doesn't. So I have to restart a few times (randomly actually) to get it to work. It is very strange what this could be connected with. It works on firefox, btw.
P.S. I have a repo with dotfiles in case it matters.

UPD: I found out that if I unload the *nvidia-drm* module (not all nvidia modules) it starts working correctly (although I have to kill wayland for that).
