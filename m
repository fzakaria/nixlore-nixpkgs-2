From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use `~/.xsession` unless some other session type is explicitly enabled in `configuration.nix`
Date: Fri, 28 Jul 2023 20:30:07 +0000
Message-ID: <177555.c1656297846@nixpkgs.nixlore.dev>
In-Reply-To: <177555@nixpkgs.nixlore.dev>
References: <177555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177555#issuecomment-1656297846
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that's correct. And I agree it's not a good approach. The issues with that overall approach should probably be discussed on #190442, however.

I do think the gnome-keyring example is a poor one, though. If you have a `.xsession` file, then it should take responsibility for any setup that should be happening. The chosen session in the display manager is completely irrelevant. At least that's the intended model.
