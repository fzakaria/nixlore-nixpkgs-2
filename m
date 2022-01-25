From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: JetBrains `remote-dev-server`
Date: Tue, 25 Jan 2022 18:12:18 +0000
Message-ID: <153335.c1021471184@nixpkgs.nixlore.dev>
In-Reply-To: <153335@nixpkgs.nixlore.dev>
References: <153335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153335#issuecomment-1021471184
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is `system.activationScripts` a `NixOS` specific configuration, or does it work with the package manager too? Sorry, I'm not too familiar with Nix itself

Yes, it is specific to NixOS ([see Options](https://search.nixos.org/options?channel=21.11&show=system.activationScripts&type=packages&query=system.activationScripts)). And this workaround will probably be opposed, because it pollutes the root. Such a change will not make it into Nixpkgs.
