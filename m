From: "work-in-progress-danny" <work-in-progress-danny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Starship prompt failing to build on MacOs
Date: Mon, 21 Feb 2022 00:42:45 +0000
Message-ID: <160876.c1046364588@nixpkgs.nixlore.dev>
In-Reply-To: <160876@nixpkgs.nixlore.dev>
References: <160876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160876#issuecomment-1046364588
X-GitHub-Login: work-in-progress-danny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I ran into the same problem yesterday too. I was able to work around it by overriding the version for now, but it looks fairly innocuous (missing a header) so I'd like to try and fix.

@jdahm I noticed the [starship version in the nix package](https://github.com/NixOS/nixpkgs/blob/2128d0aa28edef51fd8fef38b132ffc0155595df/pkgs/tools/misc/starship/default.nix#L14) is [behind](https://github.com/starship/starship/releases/tag/v1.3.0), did you overwrite/update this and it worked?
