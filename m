From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add fcitx5
Date: Sat, 28 Nov 2020 04:13:55 +0000
Message-ID: <104658.c735037414@nixpkgs.nixlore.dev>
In-Reply-To: <104658@nixpkgs.nixlore.dev>
References: <104658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104658#issuecomment-735037414
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tips: fcitx5-chinese-addons also requires a dict. Don't forget to prepare and populate it in the build recipe :P

Fixed it. Right now `fcitx5-chinese-addons` still can't be built because of broken dependency `qt515.qtwebkit`
