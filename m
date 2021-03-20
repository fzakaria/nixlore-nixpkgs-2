From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yq-go: add simple test
Date: Sat, 20 Mar 2021 02:52:35 +0000
Message-ID: <117005.c803232279@nixpkgs.nixlore.dev>
In-Reply-To: <117005@nixpkgs.nixlore.dev>
References: <117005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117005#issuecomment-803232279
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `installCheckPhase` makes this a bit simpler and it's run as part of the build not a separate step.

https://github.com/NixOS/nixpkgs/blob/d600f006643e074c2ef1d72e462e218b647a096c/pkgs/tools/text/ripgrep/default.nix#L39-L47

https://github.com/NixOS/nixpkgs/blob/d600f006643e074c2ef1d72e462e218b647a096c/pkgs/applications/misc/dasel/default.nix#L23-L32
