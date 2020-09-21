From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should dart and cache be made available when installing Flutter?
Date: Mon, 21 Sep 2020 16:06:20 +0000
Message-ID: <98405.c696214225@nixpkgs.nixlore.dev>
In-Reply-To: <98405@nixpkgs.nixlore.dev>
References: <98405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98405#issuecomment-696214225
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I already asked myself that, IMO a good way to solve that would be the flutter derivation use the dart derivation and creates a cache folder with the dart bin inside.
But for your issue with lsp-dart, you can set `lsp-dart-sdk-dir` to your dart derivation like [here](https://github.com/ericdallo/dotfiles/blob/master/.doom.d/config.el#L150-L155).
