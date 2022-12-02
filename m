From: "0009-0009-1013-986X" <0009-0009-1013-986X@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma: Wayland applications don't follow GTK theme
Date: Fri, 02 Dec 2022 15:55:15 +0000
Message-ID: <180720.c1335456808@nixpkgs.nixlore.dev>
In-Reply-To: <180720@nixpkgs.nixlore.dev>
References: <180720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180720#issuecomment-1335456808
X-GitHub-Login: 0009-0009-1013-986X
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Enabling dconf and setting the Apllication Style in System Settings worked! (Didn't need to use the terminal command.)

@SuperSamus, how did you enable it? [(I'm experiencing this problem via the Fedora KDE Spin.) Prefixing `GTK_THEME=Breeze` corrects it, but this is not a solution.](https://bugzilla.redhat.com/show_bug.cgi?id=2150358)
