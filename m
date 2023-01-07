From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: Our Paint
Date: Sat, 07 Jan 2023 10:31:52 +0000
Message-ID: <208940.c1374434376@nixpkgs.nixlore.dev>
In-Reply-To: <208940@nixpkgs.nixlore.dev>
References: <208940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208940#issuecomment-1374434376
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to package it in #209448. I don't know yet if it works because right now I'm on a computer with very low opengl version.

@ChengduLittleA could you add `$PREFIX/share/fonts/lagui` (or equivalent) to the font search path and have cmake install fonts there instead of in `~/.local`? That would make this program easier to package. Alternatively, a cmake variable to set the location of existing fonts.
