From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [20.09] Backport ShellHub package and service
Date: Thu, 31 Dec 2020 02:48:54 +0000
Message-ID: <108001.c752823651@nixpkgs.nixlore.dev>
In-Reply-To: <108001@nixpkgs.nixlore.dev>
References: <108001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108001#issuecomment-752823651
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 108001` [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- tests.nixos-functions.nixos-test

  1 package built:

- shellhub-agent

The binary did a segfault, but maybe this is because I didn't run it using the module.

BTW, I don't know what is the policy for backporting new packages to a stable release. I am only approving it here since it seems harmless.
