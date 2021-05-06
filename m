From: "jdelStrother" <jdelStrother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Thu, 06 May 2021 14:19:43 +0000
Message-ID: <105026.c833561787@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-833561787
X-GitHub-Login: jdelStrother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This may be very nececcary if I understand correctly the changes it brings from reddit posts. I believe the /nix partition somehow caused latest osx bigsur 11.3.1 to kill my apple silicon M1 computer entierly. At least that's what the official apple tech team told me today when I picked it up from service repair. But this may be totally unrelated, any nix user on silicon M1, be sure to back up everything before updating to 11.3.1. (notabene, I've had this computer less than 2 months, and very few things were installed on it, among these was nix).

Possibly you experienced https://github.com/NixOS/nix/issues/4531 ?  I ran into it on a couple of Big Sur upgrades - makes the upgrade look completely bricked, but a reboot fixes it.
