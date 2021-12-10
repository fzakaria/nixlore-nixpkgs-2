From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtmidi: 4.0.0 -> 5.0.0
Date: Fri, 10 Dec 2021 15:02:28 +0000
Message-ID: <146864.c991044873@nixpkgs.nixlore.dev>
In-Reply-To: <146864@nixpkgs.nixlore.dev>
References: <146864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146864#issuecomment-991044873
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 146864` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages built:

- bambootracker
- csound-qt
- giada
- milkytracker
- octavePackages.audio
- opl3bankeditor
- opn2bankeditor
- pianobooster
- polyphone
- ptcollab
- rtmidi
- vcv-rack
- zrythm

Tested MIDI-IN via BambooTracker, works fine.

---

Result of `nixpkgs-review pr 146864` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- giada
- ptcollab

  4 packages built:

- bambootracker
- opl3bankeditor
- opn2bankeditor
- rtmidi

---

CC @tomberek since you merged the related rtaudio bump https://github.com/NixOS/nixpkgs/pull/146836 before the branch-off, could you take a look at this as well please?
