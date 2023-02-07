From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/vte: use vte without any GUI dependencies; nixos/no-x-libs: add vte
Date: Tue, 07 Feb 2023 00:49:22 +0000
Message-ID: <213783.c1420002147@nixpkgs.nixlore.dev>
In-Reply-To: <213783@nixpkgs.nixlore.dev>
References: <213783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213783#issuecomment-1420002147
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not think it makes sense to build VTE without GTK, even though the build system currently allows it. VTE is a library providing a terminal emulator as a GTK widget and without choosing GTK version, nothing but a few ancillary files that are pointless without VTE are installed.
