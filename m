From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwupd build broken, permission error in meson-install
Date: Wed, 11 Nov 2020 00:10:27 +0000
Message-ID: <103365.c725044180@nixpkgs.nixlore.dev>
In-Reply-To: <103365@nixpkgs.nixlore.dev>
References: <103365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103365#issuecomment-725044180
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about that. On single-user non-NixOS Linux Nix installations, the sandbox allows writing to `/etc` so it did not fail for me locally and I somehow missed the ofborg failure. Should be fixed now.
