From: "mstone" <mstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 6.0.0 -> 6.1.0
Date: Sun, 26 Sep 2021 15:30:51 +0000
Message-ID: <135877.c927324622@nixpkgs.nixlore.dev>
In-Reply-To: <135877@nixpkgs.nixlore.dev>
References: <135877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135877#issuecomment-927324622
X-GitHub-Login: mstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erdnaxe from having just looked at ofborg’s comment parser, https://github.com/NixOS/ofborg/blob/released/ofborg/src/commentparser.rs, I don’t see a way to trigger a package build for a single system short of building the package everywhere since IIRC we don’t yet have access to a system-specific packageset like `legacyPackages.<system>.<package>` like the nixpkgs flake provides. Consequently, unless someone sees something better, let’s try:

@ofborg build qemu
