From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: nginx-http3 test
Date: Mon, 25 Apr 2022 05:08:10 +0000
Message-ID: <169105.c1108083298@nixpkgs.nixlore.dev>
In-Reply-To: <169105@nixpkgs.nixlore.dev>
References: <169105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169105#issuecomment-1108083298
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests run fine for me:

nix build github:Izorkin/nixpkgs/init-tests-curl#nixosTests.nginx-http3 -L
nix build github:Izorkin/nixpkgs/init-tests-curl#nixosTests.curl -L
