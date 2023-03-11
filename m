From: "lasers" <lasers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sm64ex: 0.pre+date=2021-11-30 -> unstable-2022-12-19
Date: Sat, 11 Mar 2023 00:46:20 +0000
Message-ID: <220552.c1464728095@nixpkgs.nixlore.dev>
In-Reply-To: <220552@nixpkgs.nixlore.dev>
References: <220552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220552#issuecomment-1464728095
X-GitHub-Login: lasers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@IvarWithoutBones Pinging because the bot didn't do it. EDIT: Also, see https://github.com/NixOS/nixpkgs/pull/220553.

I just do the simple thing - Updating and testing the packages.

I hope for this...
-  Allow both binaries -- Rename one of them to `sm64ex-coop`.
- Able to use `TEXTURE_FIX=1`, `NODRAWINGDISTANCE=1` which I think is already possible via overriding / overlay (?)
- Able to use `EXTERNAL_DATA=1` in `~/.local/share/sm64ex/res` for Mario 64 HD texture pack. Wiki say this would be in same place as binary.
