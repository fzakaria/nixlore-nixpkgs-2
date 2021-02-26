From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unzip: avoid hard links
Date: Fri, 26 Feb 2021 06:18:15 +0000
Message-ID: <114371.c786438836@nixpkgs.nixlore.dev>
In-Reply-To: <114371@nixpkgs.nixlore.dev>
References: <114371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114371#issuecomment-786438836
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nix optimizer will convert identical files to hardlinks to each other anyway.

I didn't realize that - indeed perhaps this is something that we should compensated for at the mksquashfs side then - https://github.com/NixOS/nixpkgs/issues/114331#issuecomment-786303990
