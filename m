From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparrow-wifi: init at 0-unstable-2024-07-25
Date: Sun, 22 Dec 2024 15:49:42 +0000
Message-ID: <259584.c2558499111@nixpkgs.nixlore.dev>
In-Reply-To: <259584@nixpkgs.nixlore.dev>
References: <259584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259584#issuecomment-2558499111
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since sparrow-wifi requires to be launched as root including GUI, in order for the desktop file to properly work I also added pkexec wrapper, that passes required variables for GUI to work on X11 and Wayland.

I tried creating policy files with `org.freedesktop.policykit.exec.allow_gui=true`, but this only passes X11 required variables through pkexec.
