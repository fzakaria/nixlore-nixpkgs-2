From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Order of system generations in boot menu has changed
Date: Tue, 24 Sep 2024 16:06:31 +0000
Message-ID: <193140.c2371724475@nixpkgs.nixlore.dev>
In-Reply-To: <193140@nixpkgs.nixlore.dev>
References: <193140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193140#issuecomment-2371724475
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The easiest solution to this is to change the option `boot.loader.systemd-boot.sortKey`. This is "nixos" by default, but you could change it to "x_nixos" should make it appear after "windows".
