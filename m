From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/modules: optimize byName
Date: Mon, 10 Jan 2022 10:44:00 +0000
Message-ID: <152046.c1008745179@nixpkgs.nixlore.dev>
In-Reply-To: <152046@nixpkgs.nixlore.dev>
References: <152046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152046#issuecomment-1008745179
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we've run tests for acme, unbound, systemd and containers to make sure system eval results are the same. they were for acme, unbound and systemd, the container tests differed only in a reference to the nixpkgs source location.

@roberth can we consider this verified?
