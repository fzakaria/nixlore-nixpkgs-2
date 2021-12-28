From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webhook: init
Date: Tue, 28 Dec 2021 15:44:27 +0000
Message-ID: <152333.c1002165885@nixpkgs.nixlore.dev>
In-Reply-To: <152333@nixpkgs.nixlore.dev>
References: <152333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152333#issuecomment-1002165885
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

right! totally forgot about that too: you'll have to add your modules to `nixos/modules/module-list.nix` for it to be loaded automatically. otherwise you'd have to explicitly import it in every configuration that uses it.
