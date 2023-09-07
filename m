From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module request: inadyn
Date: Thu, 07 Sep 2023 21:27:10 +0000
Message-ID: <242330.c1710790785@nixpkgs.nixlore.dev>
In-Reply-To: <242330@nixpkgs.nixlore.dev>
References: <242330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242330#issuecomment-1710790785
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had some time to poke around this a bit more, and it seems like inadyn cannot read credentials from the environment or a file separate to the config, so all your DDNS credentials will end up world-readable in the store.
