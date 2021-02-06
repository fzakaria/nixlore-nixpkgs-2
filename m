From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ddcutil: Install udev rool to allow group-based monitor brightness setting
Date: Sat, 06 Feb 2021 17:26:59 +0000
Message-ID: <91771.c774511289@nixpkgs.nixlore.dev>
In-Reply-To: <91771@nixpkgs.nixlore.dev>
References: <91771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91771#issuecomment-774511289
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by #111996.
It should be enough to do `hardware.i2c.enable = true` to use ddcutil/ddcui on a desktop computer.
