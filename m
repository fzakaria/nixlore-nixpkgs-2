From: "liclac" <liclac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncterm: init at 1.1
Date: Thu, 13 Jan 2022 16:42:00 +0000
Message-ID: <154828.c1012311250@nixpkgs.nixlore.dev>
In-Reply-To: <154828@nixpkgs.nixlore.dev>
References: <154828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154828#issuecomment-1012311250
X-GitHub-Login: liclac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, most of them are either false positive(?) heuristics for format strings, or like, unchecked return values for printing stuff. I actually read through them all and silenced them as they turned out to be spurious, just to make sure nothing actually concerning was getting lost in the flood. (It's how I realised I had to pass the ALSA flag, else it tries to find `soundcard.h` by looking in `/usr/include`, fails, and logs a `#warning`.)
