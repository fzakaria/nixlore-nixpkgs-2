From: "diamondburned" <diamondburned@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: widevine-cdm arm64
Date: Mon, 11 Sep 2023 07:52:33 +0000
Message-ID: <220828.c1713354862@nixpkgs.nixlore.dev>
In-Reply-To: <220828@nixpkgs.nixlore.dev>
References: <220828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220828#issuecomment-1713354862
X-GitHub-Login: diamondburned
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's my attempt at making Widevine work with Firefox on Asahi Linux M1: [diamondburned/dotfiles/Scripts/nix/machines/lilyhoshii/cfg/firefox](https://github.com/diamondburned/dotfiles/tree/hackadoll3/Scripts/nix/machines/lilyhoshii/cfg/firefox). I still can't get Spotify to work despite this, but perhaps I'm missing something.

At the very least, Firefox seems to see that the addon is there:

![image](https://github.com/NixOS/nixpkgs/assets/8463786/3bb07d48-ac15-42d8-a6b9-b42c2fbe950e)

A lot of this code is also based on https://github.com/NixOS/nixpkgs/pull/251085.

This is the furthest that I'm able to get :(

![image](https://github.com/NixOS/nixpkgs/assets/8463786/1e2cce51-9472-4331-990f-51b8882872e9)
