From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpg path of pinentry listed by nixos is not installed ...
Date: Tue, 16 May 2023 19:23:18 +0000
Message-ID: <97861.c1550232435@nixpkgs.nixlore.dev>
In-Reply-To: <97861@nixpkgs.nixlore.dev>
References: <97861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97861#issuecomment-1550232435
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've run into this bug on my pc and on my laptop, and the solution i ended up using is creating ``~/.gnupg/gpg-agent.conf`` with the contents ``pinentry-program /etc/profiles/per-user/philip/bin/pinentry``, where philip is my HOME folder, and I've got ``pinentry-gnome`` and ``gpg`` installed for my user in my nixfile.
