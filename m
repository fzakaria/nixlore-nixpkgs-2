From: "Prism019" <Prism019@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GTK3 and GTK4 applications fail to display Noto CJK fonts.
Date: Sun, 04 Dec 2022 02:41:20 +0000
Message-ID: <204181.c1336306399@nixpkgs.nixlore.dev>
In-Reply-To: <204181@nixpkgs.nixlore.dev>
References: <204181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204181#issuecomment-1336306399
X-GitHub-Login: Prism019
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does. And the problem is not just with gnome-font-viewer, it's my entire computer. GNOME panel, GNOME shell, GNOME text editor, GNOME terminal, wxWidgets applications, everything GTK has this issue, regardless if ran from the current activated system derivation or from `nix run nixos#<packageName>`.
![image](https://user-images.githubusercontent.com/7096478/205471456-9aea580e-6ccc-4576-9039-d6af9d1abd0c.png)
