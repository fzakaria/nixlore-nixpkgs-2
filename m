From: "Costabo1" <Costabo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libliftoff Project version: 0.5.0-dev
Date: Wed, 08 Mar 2023 20:46:44 +0000
Message-ID: <219571.c1460855033@nixpkgs.nixlore.dev>
In-Reply-To: <219571@nixpkgs.nixlore.dev>
References: <219571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219571#issuecomment-1460855033
X-GitHub-Login: Costabo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirillrdy

Thank you for the effort, I try your git repo and able to build  the nixos+ hyprland. However, when I try starting the Hyprland it failed to start because of this error.

[libseat] [libseat/backend/seatd.c:64] Could not connect to socket /run/seatd.sock: No such file or directory

I have only able to find this error  occurred in sway.
https://www.reddit.com/r/voidlinux/comments/mor7n5/getting_libseat_errors_when_starting_sway/

I try to create an env file  under  user/.config/hypr with the variable=hyprland, still unable to start up.  Any luck you are familiar with this error ?
