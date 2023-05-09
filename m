From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Stumpwm] Cannot load-modules anymore
Date: Tue, 09 May 2023 13:29:20 +0000
Message-ID: <228980.c1540128685@nixpkgs.nixlore.dev>
In-Reply-To: <228980@nixpkgs.nixlore.dev>
References: <228980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228980#issuecomment-1540128685
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could try building using the Makefile instead of save-lisp-and-die. I did, but then there were problems with missing HOME.  Then the problem was that the stumpwm build script seems to want to remember the value of HOME from compile-time on run-time (something like "/build")

How did stumpwm work previously in nixpkgs?
