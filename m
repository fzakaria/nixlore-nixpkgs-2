From: "sorpaas" <sorpaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GnuPG regression with YubiKey
Date: Tue, 13 Sep 2022 08:34:31 +0000
Message-ID: <188228.c1245080002@nixpkgs.nixlore.dev>
In-Reply-To: <188228@nixpkgs.nixlore.dev>
References: <188228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188228#issuecomment-1245080002
X-GitHub-Login: sorpaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or is it already fixed upstream and the package just needs to be updated?

It's actually already patched in NixOS. https://github.com/NixOS/nixpkgs/pull/187562

But it's still at `staging` now, and will take a while to reach `master` and then `nixos-unstable`.
