From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx + systemd confinement broken recently
Date: Sun, 06 Sep 2020 12:43:17 +0000
Message-ID: <96840.c687780056@nixpkgs.nixlore.dev>
In-Reply-To: <96840@nixpkgs.nixlore.dev>
References: <96840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96840#issuecomment-687780056
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has this been fixed in the meantime, or a PR filed?

I'd assume this will break peoples setups when using the `systemd-confinement` module - having multiple `ExecStarts` etc. seems pretty common.
