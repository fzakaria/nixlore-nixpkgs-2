From: "vamega" <vamega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for Apple Silicon (aarch64-darwin)
Date: Thu, 26 Aug 2021 05:37:47 +0000
Message-ID: <95903.c906109704@nixpkgs.nixlore.dev>
In-Reply-To: <95903@nixpkgs.nixlore.dev>
References: <95903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95903#issuecomment-906109704
X-GitHub-Login: vamega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ended up on this page after failing to follow the instructions that @callahad provided in a thread on [hacker news](https://news.ycombinator.com/item?id=27838456).

It seems that in version `2.4pre20210705_1f93084` as he mentions in his comment on this thread works perfectly.
I had tried two more recent versions, which failed to install with this error message:

> nix-store cannot be opened because the developer cannot be verifier

I saw this error message for both of these versions off of Hydra.
1. `nix-2.4pre20210823_af94b54-aarch64-darwin.tar.xz`
2. `nix-2.4pre20210820_7a54b10-aarch64-darwin.tar.xz`

I think there has been a regression in between these versions, in case anyone else is interested in pursuing this.
