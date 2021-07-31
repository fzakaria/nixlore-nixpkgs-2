From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq-server: 3.8.9 -> 3.8.19
Date: Sat, 31 Jul 2021 21:44:18 +0000
Message-ID: <132242.c890407093@nixpkgs.nixlore.dev>
In-Reply-To: <132242@nixpkgs.nixlore.dev>
References: <132242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132242#issuecomment-890407093
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm bad news - the nixos test is failing.

Though the `rabbitmq-server` startup procedure doesn't appear to be showing any problems, the `rabbitmqctl status` command is failing.

Experimenting with different combinations of versions, I get the feeling this is more to do with the `elixir_1_11` change than the version change itself, but it's hard to debug as `rabbitmqctl` seems to have no verbose mode or anything else that would help. :shrug:
