From: "tucos9" <tucos9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox fails to load cursors on Wayland
Date: Fri, 05 May 2023 18:08:31 +0000
Message-ID: <207339.c1536602938@nixpkgs.nixlore.dev>
In-Reply-To: <207339@nixpkgs.nixlore.dev>
References: <207339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207339#issuecomment-1536602938
X-GitHub-Login: tucos9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those experiencing this after switching to and from Plasma (in my case back to sway), I managed to fix it by running
`dconf reset /org/gnome/desktop/interface/cursor-theme`

I found the solution here: https://discourse.nixos.org/t/gnome-broke-after-trying-plasma/16019
