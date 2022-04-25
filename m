From: "volisoft" <volisoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot: nixos-rebuild switch fails with non-zero exit status
Date: Mon, 25 Apr 2022 20:50:33 +0000
Message-ID: <169693.c1109028051@nixpkgs.nixlore.dev>
In-Reply-To: <169693@nixpkgs.nixlore.dev>
References: <169693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169693#issuecomment-1109028051
X-GitHub-Login: volisoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For anyone encountering this issue, you can force the bootloader to be reinstalled and make the switch work until the issue is fixed by passing `--install-bootloader` to `nixos-rebuild`.

This worked, thanks for sharing the tip. Are there any reasons we should keep this ticket open?
