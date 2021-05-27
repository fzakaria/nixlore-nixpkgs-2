From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/nix-daemon: fix sandbox-paths option"
Date: Thu, 27 May 2021 15:20:09 +0000
Message-ID: <124237.c849722807@nixpkgs.nixlore.dev>
In-Reply-To: <124237@nixpkgs.nixlore.dev>
References: <124237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124237#issuecomment-849722807
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While breaking things, this issue was very interesting in pointing out the places where "/bin/sh" and "/usr/bin/env" were in use.
