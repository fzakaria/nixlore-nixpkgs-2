From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prismlauncher: support for glfw-wayland at runtime
Date: Wed, 06 Sep 2023 12:04:24 +0000
Message-ID: <253218.c1708219209@nixpkgs.nixlore.dev>
In-Reply-To: <253218@nixpkgs.nixlore.dev>
References: <253218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253218#issuecomment-1708219209
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This would seemingly break the game for GNOME Wayland users with NVIDIA hardware https://github.com/NixOS/nixpkgs/pull/243950#issuecomment-1638743704

for the record, testing this wrapper with the upstream flake actually works fine now (funny CSD and all), so i wouldn't say this is a major blocker. what i was originally trying to imply was that issues like that aren't exactly uncommon, and thus shouldn't be a default. for people who know this works with their hardware or want to find out, having this as an opt-in thing is pretty cool imo.

![image](https://github.com/NixOS/nixpkgs/assets/48872998/de7b23cd-30fc-4d90-acb6-6539e3b32b74)

> Significant wrapper slowdown

i'll reiterate what i said in a previous comment: this is an issue that can't be resolved until there's more progress in https://github.com/NixOS/nixpkgs/issues/172583, but as an opt in side effect from a somewhat niche override, i think it's acceptable. a warning with the override comment i mentioned [here](https://github.com/NixOS/nixpkgs/pull/253218#discussion_r1317158449) would also probably be a good idea
