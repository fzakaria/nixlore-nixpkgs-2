From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.pantheon, nixosTests.budgie: Fail the test when coredump happens
Date: Thu, 17 Aug 2023 07:26:07 +0000
Message-ID: <249561.c1681775150@nixpkgs.nixlore.dev>
In-Reply-To: <249561@nixpkgs.nixlore.dev>
References: <249561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249561#issuecomment-1681775150
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since Pantheon can block the channel, I manually grepped `dump` in the recent hydra runs [^1] and don't aware of any coredumps. 

[^1]: https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.pantheon.x86_64-linux and https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.pantheon.aarch64-linux/
