From: "bayazidbh" <bayazidbh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steamtinkerlaunch: Missing `xxd` dependency and write protections
Date: Mon, 05 Jun 2023 03:19:11 +0000
Message-ID: <226086.c1575980690@nixpkgs.nixlore.dev>
In-Reply-To: <226086@nixpkgs.nixlore.dev>
References: <226086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226086#issuecomment-1575980690
X-GitHub-Login: bayazidbh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aren't there build options to make packages writeable? According to home-manager, nix-build can accept the `--no-write-lock-file` option, and is it not possible to just enable that for stl in a similar way to how certain nixpkgs have an unwrapped option?
