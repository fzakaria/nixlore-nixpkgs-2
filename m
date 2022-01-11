From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdvlk: fix repo hash
Date: Tue, 11 Jan 2022 14:19:13 +0000
Message-ID: <154562.c1010008749@nixpkgs.nixlore.dev>
In-Reply-To: <154562@nixpkgs.nixlore.dev>
References: <154562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154562#issuecomment-1010008749
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos-unstable` is a read only branch and actually contains the latest "verified" git commits of the `master` branch. As soon as the [trunk-combined/tested](https://hydra.nixos.org/job/nixos/trunk-combined/tested) job succeeds at https://github.com/NixOS/nixpkgs/commit/f0ed9541586dbc2209501b9cdce876c703336e88 and particular jobset evaluation was built completely, the commit (https://github.com/NixOS/nixpkgs/commit/f0ed9541586dbc2209501b9cdce876c703336e88) will be pushed to `nixos-unstable` automatically too. You can track the status via https://github.com/NixOS/nixpkgs/tree/nixos-unstable and https://status.nixos.org/.
