From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mix2nix: init at 0.1.2
Date: Wed, 19 May 2021 07:57:03 +0000
Message-ID: <121555.c843846363@nixpkgs.nixlore.dev>
In-Reply-To: <121555@nixpkgs.nixlore.dev>
References: <121555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121555#issuecomment-843846363
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a quick note to say there were some changes since the initial mix2nix release. I tested with a private app and with the elixir_ls repo. I didn't see a problem.
The biggest change being that when the mix.lock doesn't specify a builder, mix2nix will default to buildRebar3.
This comment is just for information and doesn't require anything done.
