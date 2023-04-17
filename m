From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freeswitch python module
Date: Mon, 17 Apr 2023 16:42:10 +0000
Message-ID: <226585.c1511721523@nixpkgs.nixlore.dev>
In-Reply-To: <226585@nixpkgs.nixlore.dev>
References: <226585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226585#issuecomment-1511721523
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The install script attempts [to copy](https://github.com/signalwire/freeswitch/blob/106e8b38f0a97081328cdd8ba25412d0e8dac689/src/mod/languages/mod_python3/Makefile.am#L29) `freeswitch.py` into Python's site-packages directory, which obviously won't work since that directory is read-only. Not sure if it's possible to properly package this module.
