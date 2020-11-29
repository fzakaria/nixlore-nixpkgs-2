From: "Limvot" <Limvot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mautrix: 0.5.8 -> 0.8.3, mautrix-telegram: 0.8.2 -> 0.9.0, python3Packages.telethon: 1.14.0 -> 1.17.5
Date: Sun, 29 Nov 2020 19:00:29 +0000
Message-ID: <105336.c735439217@nixpkgs.nixlore.dev>
In-Reply-To: <105336@nixpkgs.nixlore.dev>
References: <105336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105336#issuecomment-735439217
X-GitHub-Login: Limvot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this update makes the service not work for me, as it doesn't install anything in the bin folder:
`/nix/store/6gnd9dl9pbh1fnlx6zgd5n22xx54kzr3-python3.8-mautrix-telegram-0.9.0/bin/mautrix-telegram: No such file or directory`

I'm guessing this is due to https://github.com/tulir/mautrix-telegram/commit/a565853c5e57a5671ebe4da178a5ac3d02a5005c
but I'm not sure.
