From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notcurses: init at 2.1.0
Date: Fri, 18 Dec 2020 13:27:57 +0000
Message-ID: <106993.c748084143@nixpkgs.nixlore.dev>
In-Reply-To: <106993@nixpkgs.nixlore.dev>
References: <106993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106993#issuecomment-748084143
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This worked on my ubuntu+nixpkgs and my NixOS machine. It probably should go into the maintainer's thought queue to support the QR code stuff (I'll never need it, but it is an advertised part of the code base) in the future.

This requires packaging libqrencode, right? I actually tried to do this locally ~~but it appears that `notcurses` expects to find the library files relative to its own source directory..~~ that was just me being stupid!
