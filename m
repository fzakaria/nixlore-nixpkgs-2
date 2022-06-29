From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qutebrowser needs the library tldextract in order for qute-pass to work
Date: Wed, 29 Jun 2022 20:52:42 +0000
Message-ID: <179361.c1170482268@nixpkgs.nixlore.dev>
In-Reply-To: <179361@nixpkgs.nixlore.dev>
References: <179361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179361#issuecomment-1170482268
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/home/jon/.local/share/qutebrowser/userscripts/qute-pass` is not a path that home-manager would write to.
Just remove that file and you should be good.
