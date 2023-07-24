From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stunnel: Allow "accept" _or_ "sni" in server configs
Date: Mon, 24 Jul 2023 04:15:15 +0000
Message-ID: <245112.c1647172164@nixpkgs.nixlore.dev>
In-Reply-To: <245112@nixpkgs.nixlore.dev>
References: <245112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245112#issuecomment-1647172164
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @lschuermann (not sure why ofborg didn't)

@ofborg eval nixosTests.stunnel

I've checked the sni option exists and acts like listen, so if this passes tests it's fine with me. FWIW I no longer use the stunnel module, so I'm not sure I'm really fit for these reviews :P
