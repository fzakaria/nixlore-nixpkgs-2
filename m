From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Element / Electron segfaults or aborts randomly when starting
Date: Sun, 21 Jan 2024 19:59:38 +0000
Message-ID: <226301.c1902744509@nixpkgs.nixlore.dev>
In-Reply-To: <226301@nixpkgs.nixlore.dev>
References: <226301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226301#issuecomment-1902744509
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fogti can you try if changing the electron version to the one upstream uses fixes the issue and create a pull request for it? Then we can close this issue.

https://github.com/NixOS/nixpkgs/blob/d2003f2223cbb8cd95134e4a0541beea215c1073/pkgs/applications/networking/instant-messengers/element/element-desktop.nix#L11
