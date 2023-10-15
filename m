From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Control Center crashes when opening Mouse section
Date: Sun, 15 Oct 2023 06:22:13 +0000
Message-ID: <253928.c1763289484@nixpkgs.nixlore.dev>
In-Reply-To: <253928@nixpkgs.nixlore.dev>
References: <253928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253928#issuecomment-1763289484
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was running into this on my custom gnome session sway-gnome.

Which seemed to be fixed by adding: https://github.com/coreyoconnor/sway-gnome/blob/master/default.nix#L62

Tho I'm pretty sure the normal gnome session should have that done already.
