From: "3JlOy-PYCCKUi" <3JlOy-PYCCKUi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/x11/display-managers: don't touch graphical-session.target in xsession-wrapper
Date: Fri, 07 Jul 2023 18:48:03 +0000
Message-ID: <233981.c1625879655@nixpkgs.nixlore.dev>
In-Reply-To: <233981@nixpkgs.nixlore.dev>
References: <233981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233981#issuecomment-1625879655
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

well, i tested bspwm and dk (via sddm), both started fine, but auto start via systemd user services is broken, cuz graphical-session.target is not started/reached

i don't get purpose of this pr, from my point of view it just breaks things

(i just applied this pr as patch to f292b4964cb71f9dfbbd30dc9f511d6165cd109b commit)
