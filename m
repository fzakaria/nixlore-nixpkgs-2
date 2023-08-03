From: "twahtera" <twahtera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Musescore 4.1.0 segfault on launch
Date: Thu, 03 Aug 2023 14:56:12 +0000
Message-ID: <244409.c1664144099@nixpkgs.nixlore.dev>
In-Reply-To: <244409@nixpkgs.nixlore.dev>
References: <244409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244409#issuecomment-1664144099
X-GitHub-Login: twahtera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same crash. I was able to get musescore running again by removing `gtk-font-name=Noto Sans,10` from my `~/.config/gtk-3.0/settings.ini`. Didn't do any testing on whether it's the font itself that's somehow the problem.
