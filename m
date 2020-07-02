From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Brasero: can't make 1-to-1 copy of discs
Date: Thu, 02 Jul 2020 20:19:28 +0000
Message-ID: <92087.c653203327@nixpkgs.nixlore.dev>
In-Reply-To: <92087@nixpkgs.nixlore.dev>
References: <92087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92087#issuecomment-653203327
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like that is part of `cdrkit` would have to be added here:

https://github.com/NixOS/nixpkgs/blob/66d0b2a0d05dc526e1d6d30d7289282e63af0ceb/pkgs/tools/cd-dvd/brasero/default.nix#L8

or here:

https://github.com/NixOS/nixpkgs/blob/66d0b2a0d05dc526e1d6d30d7289282e63af0ceb/pkgs/tools/cd-dvd/brasero/wrapper.nix#L4
