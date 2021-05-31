From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbutils: 012 -> 013
Date: Mon, 31 May 2021 15:14:04 +0000
Message-ID: <125097.r672398896@nixpkgs.nixlore.dev>
In-Reply-To: <125097@nixpkgs.nixlore.dev>
References: <125097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125097#pullrequestreview-672398896
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The man page does not use it [any more](https://github.com/gregkh/usbutils/commit/94986fc7abcc6bd932a3f45501e83f4f5a4126f2) but the `lsusb.py` still needs it and will not work without it.
