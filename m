From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware: Unrecognized git object type: tag
Date: Fri, 26 Feb 2021 08:31:00 +0000
Message-ID: <114439.c786493627@nixpkgs.nixlore.dev>
In-Reply-To: <114439@nixpkgs.nixlore.dev>
References: <114439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114439#issuecomment-786493627
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> error: object b5637a2a32eefcfbb39f072abbb2e7eab96385ac: zeroPaddedFilemode: contains zero-padded file modes
> fatal: fsck error in packed object
> fatal: index-pack failed
> ```

How do you get that? When I check out that repo and run `git fsck` I do see `zeroPaddedFilemode: contains zero-padded file modes` warnings but no `fatal: fsck error in packed object`

> The remote git repository is corrupted and would need a `git fsck`

If I clone the repo, `git fsck` doesn't see problems. When I push it somewhere else and point ./pkgs/os-specific/linux/firmware/firmware-linux-nonfree/default.nix to that, it shows the same problem with that repo.
