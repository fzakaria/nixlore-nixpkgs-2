From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncoid: unable to destroy snapshots
Date: Fri, 17 Feb 2023 05:29:02 +0000
Message-ID: <216614.c1434122727@nixpkgs.nixlore.dev>
In-Reply-To: <216614@nixpkgs.nixlore.dev>
References: <216614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216614#issuecomment-1434122727
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't run into any errors about those packages missing, and it looks like the `sanoid` package in `nixpkgs` (which includes `syncoid`) explicitly makes those available on `$PATH` for `syncoid`: https://github.com/NixOS/nixpkgs/blob/c43f676c938662072772339be6269226c77b51b8/pkgs/tools/backup/sanoid/default.nix#L39

What exactly is a local *target* in Syncoid jargon?
