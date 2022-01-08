From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtr-exporter: init at 0.1.0 (3ce854a5)
Date: Sat, 08 Jan 2022 12:18:56 +0000
Message-ID: <153987.r847148087@nixpkgs.nixlore.dev>
In-Reply-To: <153987@nixpkgs.nixlore.dev>
References: <153987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153987#pullrequestreview-847148087
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the new module also has to be added to `nixos/modules/module-list.nix` to be loaded by default, otherwise it'll have to be imported manually every time it is used.
