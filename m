From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox 112.0+ crashes on Wayland with scaling
Date: Tue, 18 Apr 2023 14:52:01 +0000
Message-ID: <226539.c1513295566@nixpkgs.nixlore.dev>
In-Reply-To: <226539@nixpkgs.nixlore.dev>
References: <226539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226539#issuecomment-1513295566
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I expect that's triggered by https://gitlab.gnome.org/GNOME/mutter/-/merge_requests/2815 which we pulled during gnome 43 -> 44.  I still expect it's a Firefox bug, only mutter now got stricter.
