From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Figuring out *where* a package is marked as broken is difficult
Date: Wed, 28 Oct 2020 14:48:12 +0000
Message-ID: <100854.c717983768@nixpkgs.nixlore.dev>
In-Reply-To: <100854@nixpkgs.nixlore.dev>
References: <100854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100854#issuecomment-717983768
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed that's not trivial. See:

https://github.com/NixOS/nixpkgs/blob/630f19b3ef9cebef1b85bc5c8c6e1fe2a3c6aa01/pkgs/desktops/plasma-5/default.nix#L86

And:

https://github.com/NixOS/nixpkgs/commit/575b3a053aacd5630b44cc73c4e5505baebfe6d5

And the fix: #101369
