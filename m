From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Waybar "wlr/workspaces" module unknown
Date: Mon, 31 Jan 2022 17:30:35 +0000
Message-ID: <157101.c1026029409@nixpkgs.nixlore.dev>
In-Reply-To: <157101@nixpkgs.nixlore.dev>
References: <157101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157101#issuecomment-1026029409
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

waybar has to be compiled with the experimental option 
https://github.com/Alexays/Waybar/blob/9b399ea2bba38cd12fd0e6881dee075870f0fcb4/meson_options.txt#L15

https://github.com/Alexays/Waybar/blob/9b399ea2bba38cd12fd0e6881dee075870f0fcb4/src/factory.cpp#L33
