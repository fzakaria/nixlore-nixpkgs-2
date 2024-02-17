From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE System Color Corrections doesn't load libraries
Date: Sat, 17 Feb 2024 16:30:00 +0000
Message-ID: <105806.c1950250032@nixpkgs.nixlore.dev>
In-Reply-To: <105806@nixpkgs.nixlore.dev>
References: <105806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105806#issuecomment-1950250032
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @patka-123,

After having put `services.colord.enable = true;` (see : https://github.com/NixOS/nixpkgs/blob/nixos-23.11/nixos/modules/services/x11/desktop-managers/plasma5.nix#L296) in my configuration, I can see the menu seems to be working.

However trying to import a profile fails, I'm not sure exactly why : 
![image](https://github.com/NixOS/nixpkgs/assets/14914796/941fea3e-0bd2-4d1f-b242-08e0fcc03bfd)

But I believe this issue can be closed as solved.
