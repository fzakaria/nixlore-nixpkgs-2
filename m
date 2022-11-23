From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: msmtp: msmtpq broken on darwin (ping)
Date: Wed, 23 Nov 2022 02:56:41 +0000
Message-ID: <195532.c1324484168@nixpkgs.nixlore.dev>
In-Reply-To: <195532@nixpkgs.nixlore.dev>
References: <195532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195532#issuecomment-1324484168
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And to answer your question, ping is excluded because on nixos we *have* to pick up the impure version in `/run/wrappers/bin` rather than the binary directly from inetutils.
