From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Celeste
Date: Thu, 23 Feb 2023 01:48:45 +0000
Message-ID: <215322.c1441121271@nixpkgs.nixlore.dev>
In-Reply-To: <215322@nixpkgs.nixlore.dev>
References: <215322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215322#issuecomment-1441121271
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tracking down the line mentioned, it looks like it's failing to find `rclone` https://github.com/hwittenborn/celeste/blob/main/celeste/src/login/gdrive.rs#L41-L46

I added rclone to the executable's `$PATH`.



> When I attempted to syncronize my Dropbox, I went to select a local folder to sync and it crashed with

No idea how to fix this. What desktop environment are you running? I hope it just works in GNOME and KDE.
