From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: quarto for darwin
Date: Mon, 28 Aug 2023 13:15:11 +0000
Message-ID: <251957.c1695681876@nixpkgs.nixlore.dev>
In-Reply-To: <251957@nixpkgs.nixlore.dev>
References: <251957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251957#issuecomment-1695681876
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So following the advice from this old thread: https://releases.nixos.org/nix-dev/2016-June/020541.html

solved the issue, quarto now successfully installs on macOS. Here's the line I added to the `default.nix` file: https://github.com/b-rodrigues/nixpkgs/blob/572a740bfffb56dbea63fda503754107d6c01e6b/pkgs/development/libraries/quarto/default.nix#L24

So now the question becomes: how can I rewrite this expression so that it works of both linux and darwin?
