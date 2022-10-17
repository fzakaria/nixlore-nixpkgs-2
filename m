From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird-{,bin-}unwrapped: 102.3.2 -> 102.3.3
Date: Mon, 17 Oct 2022 13:03:09 +0000
Message-ID: <196408.c1280827111@nixpkgs.nixlore.dev>
In-Reply-To: <196408@nixpkgs.nixlore.dev>
References: <196408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196408#issuecomment-1280827111
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 196408` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- thunderbird-unwrapped (thunderbirdPackages.thunderbird ,thunderbirdPackages.thunderbird-102)

When I run `nixpkgs-review  rev HEAD` from the `thunderbird` branch, I get more packages built (not sure why this happens):

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built:

- thunderbird
- thunderbird-bin
- thunderbird-bin-unwrapped
- thunderbird-unwrapped
- thunderbird-wayland

`${thunderbird}/bin/thunderbird` ran fine for me.
