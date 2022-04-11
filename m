From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xfce4: option to disable xfce4-screensaver
Date: Mon, 11 Apr 2022 07:29:04 +0000
Message-ID: <168196.r937568967@nixpkgs.nixlore.dev>
In-Reply-To: <168196@nixpkgs.nixlore.dev>
References: <168196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168196#pullrequestreview-937568967
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do you think it would make sense to make a standalone option for xfce4-screensaver to be enabled even on non-xfce (like slock can be enabled without dwm) and only have xfce.enable = true set this option to `lib.mkDefault true` ?
