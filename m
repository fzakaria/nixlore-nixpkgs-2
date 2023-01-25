From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin opensource packages are no longer available
Date: Wed, 25 Jan 2023 22:19:30 +0000
Message-ID: <201348.c1404303268@nixpkgs.nixlore.dev>
In-Reply-To: <201348@nixpkgs.nixlore.dev>
References: <201348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201348#issuecomment-1404303268
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is going to sound really strange, but the difference is whether I use `--substituters ssh://hermes` to pull package from my laptop. With that, I get lots of errors about hash mismatches on core Apple packages; without that option, everything builds fine.
