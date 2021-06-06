From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/test-driver: cleanup "dead" code
Date: Sun, 06 Jun 2021 17:58:36 +0000
Message-ID: <125971.c855437306@nixpkgs.nixlore.dev>
In-Reply-To: <125971@nixpkgs.nixlore.dev>
References: <125971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125971#issuecomment-855437306
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To resolve the usages of `create_command` without providing a `startCommand`, I'll remove the first commit and rather will implement a convenience `StartCommand` a little later so that we continue to provide a quick way to start machines without depending on any nix-native testing implementation. On the long run, I doubt this is what we want, but refactoring this here, would get me too much off track.
