From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [nodePackages.*] Make `node` packages play well with `nix-direnv`
Date: Mon, 10 Oct 2022 11:51:52 +0000
Message-ID: <195268.c1273199783@nixpkgs.nixlore.dev>
In-Reply-To: <195268@nixpkgs.nixlore.dev>
References: <195268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195268#issuecomment-1273199783
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't a nix-direnv or nodePackages issue -- `nix develop` is a different command compared to `nix shell`.

`nix develop` drops you into a shell with the derivation's `nativeBuildInputs` and environment variables -- this obviously isn't what you want, you want the behavior of `nix shell`.

As such, I think it's appropriate to close this issue.
