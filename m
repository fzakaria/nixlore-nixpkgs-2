From: "jshholland" <jshholland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foot: 1.9.0 -> 1.9.2
Date: Wed, 06 Oct 2021 09:52:22 +0000
Message-ID: <140741.c935871975@nixpkgs.nixlore.dev>
In-Reply-To: <140741@nixpkgs.nixlore.dev>
References: <140741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140741#issuecomment-935871975
X-GitHub-Login: jshholland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built and runs fine, as far as I can see, although any terminfo issues are probably masked on my system due to having `foot.terminfo` in `environment.systemPackages`. Tested with top, kakoune and ncdu with no issues.

Result of `nixpkgs-review pr 140741` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- foot
