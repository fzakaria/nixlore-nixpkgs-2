From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple SBCL versions load wrong ASDF file
Date: Tue, 13 Apr 2021 17:06:47 +0000
Message-ID: <119343.c818899170@nixpkgs.nixlore.dev>
In-Reply-To: <119343@nixpkgs.nixlore.dev>
References: <119343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119343#issuecomment-818899170
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Sure! I also remembered that I have the lorri daemon running but I'm not always clear on when lorri updates my project derivations, so that may be part of the issue. I even updated my global SBCL install to 2.1.2, but I still get the same error.

Hm. Maybe it's a good idea to try unsetting all the variables with NIX_LISP in the name before entering the nix develop environment. (As I do not actually use nix develop, I have no idea what would be the proper way to specify this specifically for nix-shell and nix develop in the wrapper…)
