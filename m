From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cdemu: missing Dbus service (regression)
Date: Fri, 06 Oct 2023 18:05:29 +0000
Message-ID: <154613.c1751203256@nixpkgs.nixlore.dev>
In-Reply-To: <154613@nixpkgs.nixlore.dev>
References: <154613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154613#issuecomment-1751203256
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TheOddler that looks like you don't have the cdemu kernel module loaded.

Do you have [`programs.cdemu.enable = true`](https://search.nixos.org/options?channel=unstable&show=programs.cdemu.enable&from=0&size=50&sort=relevance&type=packages&query=cdemu) and added yourself to the `cdrom` group?

Also check `lsmod | grep vhba`
