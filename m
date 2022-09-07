From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kanidm: Add cacerts path to unixd service
Date: Wed, 07 Sep 2022 12:03:01 +0000
Message-ID: <189975.rc964756754@nixpkgs.nixlore.dev>
In-Reply-To: <189975.rc964698271@nixpkgs.nixlore.dev>
References: <189975@nixpkgs.nixlore.dev> <189975.rc964698271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189975#discussion_r964756754
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kanidm.nix b/nixos/tests/kanidm.nix
> @@ -71,5 +77,7 @@ import ./make-test-python.nix ({ pkgs, ... }:
>          client.wait_until_succeeds("kanidm login -D anonymous && kanidm self whoami | grep anonymous@${serverDomain}")

Good question, that is probably my code. I'm don't remember any reasons for it. Did you try running it with `succeed`?
