From: "ChengduLittleA" <ChengduLittleA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: Our Paint
Date: Sun, 08 Jan 2023 04:23:18 +0000
Message-ID: <208940.c1374705433@nixpkgs.nixlore.dev>
In-Reply-To: <208940@nixpkgs.nixlore.dev>
References: <208940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208940#issuecomment-1374705433
X-GitHub-Login: ChengduLittleA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonascarpay Any idea you could give me the stack trace on where it crashed? I think laGUI should not crash if there's at least one font that's loaded, so the crash might be other issue like graphics. (I later found out there's a typo in monospace font loader...)

@fgaz I updated CMake list to install fonts into a prefix if the variable is not manually set. Default is `LAGUI_FONT_CUSTOM_PATH=$ENV{HOME}/.local/share/fonts/lagui` . Go check out the latest code on my repo.
