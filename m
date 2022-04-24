From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot: nixos-rebuild switch fails with non-zero exit status
Date: Sun, 24 Apr 2022 23:18:40 +0000
Message-ID: <169693.c1107937481@nixpkgs.nixlore.dev>
In-Reply-To: <169693@nixpkgs.nixlore.dev>
References: <169693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169693#issuecomment-1107937481
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, if you installed the bad version of the bootloader, even after you've gotten a nixpkgs with the issue fixed, you'll have to either remove those files or add the flag to replace them once to get a set with the right identifiers installed. Further updates will work properly though.
