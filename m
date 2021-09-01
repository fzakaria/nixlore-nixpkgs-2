From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tasks/network-interfaces: Assign mac to new wlan interface instead of underlying one
Date: Wed, 01 Sep 2021 05:56:59 +0000
Message-ID: <135315.c909922220@nixpkgs.nixlore.dev>
In-Reply-To: <135315@nixpkgs.nixlore.dev>
References: <135315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135315#issuecomment-909922220
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `-I` flag is not necessary, but the command is correct.
Alternatively, you can use of the `nixosTests` attribute and run just this test case:

`nix-build -A nixosTests.networking.scripted.wlanInterface`
