From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warning: unknown setting 'extra-sandbox-paths'
Date: Wed, 04 Nov 2020 00:53:31 +0000
Message-ID: <102632.c721452236@nixpkgs.nixlore.dev>
In-Reply-To: <102632@nixpkgs.nixlore.dev>
References: <102632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102632#issuecomment-721452236
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This most likely is from https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/nix-daemon.nix#L43 and caused by https://github.com/NixOS/nix/commit/ff4dea63c9403880500f82ce273713ecf793d2d9
