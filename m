From: "peperunas" <peperunas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim 0.5.0 fails to build
Date: Fri, 01 Oct 2021 12:30:44 +0000
Message-ID: <137829.c932187793@nixpkgs.nixlore.dev>
In-Reply-To: <137829@nixpkgs.nixlore.dev>
References: <137829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137829#issuecomment-932187793
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Absolutely, that was the issue!

I solved it by setting `package = neovim-unwrapped`.

As a side note, why does neovim need wrapping?
