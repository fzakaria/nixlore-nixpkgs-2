From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nats: loosen systemd syscall filter
Date: Tue, 27 Sep 2022 20:28:11 +0000
Message-ID: <193211.c1260011421@nixpkgs.nixlore.dev>
In-Reply-To: <193211@nixpkgs.nixlore.dev>
References: <193211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193211#issuecomment-1260011421
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@c0deaddict Running `nixos/tests/nats.nix` works with the current module. Could you maybe extend the test with a case that crashes without this fix?
