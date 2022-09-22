From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subversion with openssl_3 hangs connecting to https server, rollback to openssl_1_1 fixes it
Date: Thu, 22 Sep 2022 16:58:27 +0000
Message-ID: <192225.c1255301863@nixpkgs.nixlore.dev>
In-Reply-To: <192225@nixpkgs.nixlore.dev>
References: <192225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192225#issuecomment-1255301863
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general? The tests are documented here https://nixos.org/manual/nixos/stable/#sec-nixos-tests.

We have snakeoil TLS certs for tests somewhere in `nixos/tests`, which you can reuse. I'm not sure there are any good examples tests for testing something like subversion. Maybe one of the git* tests like https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/gitea.nix?
