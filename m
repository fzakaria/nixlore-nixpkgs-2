From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: extlinux doesn't install from nixos-rebuild
Date: Mon, 14 Dec 2020 04:25:35 +0000
Message-ID: <90182.c744156898@nixpkgs.nixlore.dev>
In-Reply-To: <90182@nixpkgs.nixlore.dev>
References: <90182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90182#issuecomment-744156898
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it were to be done, I guess it would be a separate entry not `generic-extlinux`, but most likely `syslinux` or `extlinux`. Because as @flokli pointed out, the file format is being used by different bootloaders.

To that list, we can also add *petitboot*, which \[citation needed\] also uses the same file format.
