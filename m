From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME shell 44 crashes if GNOME boxes from Nix shell installs Debian 11 x86_64 (netinst)
Date: Sat, 15 Apr 2023 22:23:48 +0000
Message-ID: <226355.c1509989648@nixpkgs.nixlore.dev>
In-Reply-To: <226355@nixpkgs.nixlore.dev>
References: <226355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226355#issuecomment-1509989648
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There would typically be some error messages preceding the crash.
And the stack trace in journal is typically not as useful as the one you would get from running `coredumpctl gdb` and then `bt full`.
Also, was that X or Wayland session?
Can you reproduce the crash repeatedly?
