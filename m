From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tmate-ssh-server: init module
Date: Mon, 03 Oct 2022 17:45:03 +0000
Message-ID: <192270.c1265811918@nixpkgs.nixlore.dev>
In-Reply-To: <192270@nixpkgs.nixlore.dev>
References: <192270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192270#issuecomment-1265811918
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason running the tests with `nix run .#nixosTests.tmate-ssh-server.driver`
worked, but running with `nix-build ./nixos/release.nix -A tests.tmate-ssh-server` did not. With the changes in https://github.com/NixOS/nixpkgs/pull/192270/commits/0627875e671c0e2660ccb9236513ec0209b6c0a6 should work on both cases.

@mkaito I also added myself as maintainer.
