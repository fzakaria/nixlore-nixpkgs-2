From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _1password-gui: 8.10.4 -> 8.10.6
Date: Thu, 08 Jun 2023 08:21:21 +0000
Message-ID: <232718.c1582123406@nixpkgs.nixlore.dev>
In-Reply-To: <232718@nixpkgs.nixlore.dev>
References: <232718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232718#issuecomment-1582123406
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those interested, I received the following response from 1password support about the recent Wayland issues:

> After speaking with the development team, it appears that xwayland will be required for full 1Password for Linux (desktop app) functionality for the time being. Currently Wayland is not fully supported and is expected to have some issues at this time.

While 1password works just well enough for me under Wayland, it appears that's not the case for quite a lot of people, so a PR removing `NIXOS_OZONE_WL` or adding some sort of warning, or making the wayland flags even more opt-in would not be unwelcome.
