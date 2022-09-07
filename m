From: "Tasqa" <Tasqa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kanidm: Add cacerts path to unixd service
Date: Wed, 07 Sep 2022 10:59:02 +0000
Message-ID: <189975.rc964698271@nixpkgs.nixlore.dev>
In-Reply-To: <189975.patch.fb3f7d70b438@nixpkgs.nixlore.dev>
References: <189975@nixpkgs.nixlore.dev> <189975.patch.fb3f7d70b438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189975#discussion_r964698271
X-GitHub-Login: Tasqa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kanidm.nix b/nixos/tests/kanidm.nix
> @@ -71,5 +77,7 @@ import ./make-test-python.nix ({ pkgs, ... }:
>          client.wait_until_succeeds("kanidm login -D anonymous && kanidm self whoami | grep anonymous@${serverDomain}")

What is the reason this is a `wait_until_succeeds` instead of a `succeed`? In previous commands it is already established the service is up and responds right?
