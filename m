From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cachix,hercules-ci-{agent,cnix-expr,cnix-store}: bump nix pin to 2_12
Date: Sun, 22 Jan 2023 23:47:30 +0000
Message-ID: <208233.c1399644088@nixpkgs.nixlore.dev>
In-Reply-To: <208233@nixpkgs.nixlore.dev>
References: <208233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208233#issuecomment-1399644088
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should override `haskellPackages` to make sure it's updated in all places. Also 2.13.1 still has a known regression.
