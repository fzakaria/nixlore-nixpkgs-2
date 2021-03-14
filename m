From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squeekboard: init at unstable-2021-03-09
Date: Sun, 14 Mar 2021 01:10:03 +0000
Message-ID: <116253.c798811703@nixpkgs.nixlore.dev>
In-Reply-To: <116253@nixpkgs.nixlore.dev>
References: <116253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116253#issuecomment-798811703
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can't you just use `buildRustPackage` and pass cargoUpdateHook to that?

The package uses meson build system which then is most likely not used.
