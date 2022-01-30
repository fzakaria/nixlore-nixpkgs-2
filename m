From: "Riey" <Riey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pulseaudio: remove broken support for 32bit on 64bit systems
Date: Sun, 30 Jan 2022 09:31:00 +0000
Message-ID: <157352.c1025104463@nixpkgs.nixlore.dev>
In-Reply-To: <157352@nixpkgs.nixlore.dev>
References: <157352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157352#issuecomment-1025104463
X-GitHub-Login: Riey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also have this issue in current master (not pulseaudio but pipewire/alsa.enable = true)

with this patch, I check speaker-test alsamixer and some steam games(Hollow Knight and Oxygen Not included) and works fine
