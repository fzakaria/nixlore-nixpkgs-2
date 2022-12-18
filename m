From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl-impersonate: init at 0.5.4 and replace curl-impersonate-bin
Date: Sun, 18 Dec 2022 17:49:23 +0000
Message-ID: <194310.c1356844399@nixpkgs.nixlore.dev>
In-Reply-To: <194310@nixpkgs.nixlore.dev>
References: <194310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194310#issuecomment-1356844399
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That last push was just a minor nit in the NixOS test, but functionally nothing is different. I only changed `#!/bin/sh` in the test script to `#!${pkgs.runtimeShell}`

Edit: I forget that `pkgs.writeShellScript` exists and automatically uses `pkgs.runtimeShell` so I just pushed again to use that instead
