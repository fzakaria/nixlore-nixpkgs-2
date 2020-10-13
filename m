From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: 0.45.2 -> 0.46.0
Date: Tue, 13 Oct 2020 14:05:24 +0000
Message-ID: <100043.c707762300@nixpkgs.nixlore.dev>
In-Reply-To: <100043@nixpkgs.nixlore.dev>
References: <100043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100043#issuecomment-707762300
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there anything wrong with disabling this test?

Maybe we could but could you also run the tests directly on the upstream repo and fill an issue upstream?

```sh
git clone https://github.com/starship/starship.git
cd starship
nix-shell -p cargo
cargo test
```
