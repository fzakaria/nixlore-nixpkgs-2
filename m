From: "senpro-ingwersenk" <senpro-ingwersenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 5 support
Date: Wed, 16 Jul 2025 07:57:06 +0000
Message-ID: <260754.c3077436201@nixpkgs.nixlore.dev>
In-Reply-To: <260754@nixpkgs.nixlore.dev>
References: <260754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-3077436201
X-GitHub-Login: senpro-ingwersenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Been a hot minute since the last post - and since that device launched, no less.

We use Rasperry Pis as monitoring agents running containers, scrapers and the likes and a collegue ordered a set of Pi5s. Since we use NixOS (with the `configuration.nix` way, not flakes) I went looking for what I could do to boot it.

No GPU needed, but ethernet is absolutely required. What'd be the way to move forward? edk2 and ACPI? Or are there prepared, dedicated Pi5 images I could use, put our configuration.nix in with a few modifications?

Thanks!
