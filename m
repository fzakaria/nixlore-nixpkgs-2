From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firewall started before all users created
Date: Mon, 07 Dec 2020 13:21:10 +0000
Message-ID: <106127.c739914422@nixpkgs.nixlore.dev>
In-Reply-To: <106127@nixpkgs.nixlore.dev>
References: <106127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106127#issuecomment-739914422
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be fixed by https://github.com/NixOS/nixpkgs/pull/105354#issuecomment-736541980   ( Make `nscd` an early-boot service. such that we keep the promise that system users are properly reachable after `sysinit.target` is reached
