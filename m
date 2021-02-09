From: "ddfisher" <ddfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir: remove hardcoded certificate path for curl
Date: Tue, 09 Feb 2021 23:05:18 +0000
Message-ID: <112580.c776303636@nixpkgs.nixlore.dev>
In-Reply-To: <112580@nixpkgs.nixlore.dev>
References: <112580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112580#issuecomment-776303636
X-GitHub-Login: ddfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[amqp1.0-client](https://github.com/discord/rabbitmq-amqp1.0-client).  It'll work fine if you compile it directly via `make`, but will fail when built as a dependency via `mix` (because in that case the problematic environment variable will be present).
