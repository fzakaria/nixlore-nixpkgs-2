From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Tue, 02 Mar 2021 17:19:17 +0000
Message-ID: <112477.c789071188@nixpkgs.nixlore.dev>
In-Reply-To: <112477@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#issuecomment-789071188
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada `mix.loadPaths`. You can test with https://github.com/mkg20001/hubs-flake

Just change defaultPackage to .reticulum, change the nixpkgs input so it points to your branch and run "nix build" using the nixFlakes version of nix
