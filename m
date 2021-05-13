From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Thu, 13 May 2021 06:50:05 +0000
Message-ID: <122068.c840354214@nixpkgs.nixlore.dev>
In-Reply-To: <122068@nixpkgs.nixlore.dev>
References: <122068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122068#issuecomment-840354214
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python39.x86_64-darwin` [now builds](https://hydra.nixos.org/build/142960501) again, too.  I expect it was also a consequence of the `llvm*Packages` rework.

I think `lua51Packages.luarocks` is now the biggest single regression in terms build count (all platforms).  Though darwin has more than 20k builds to finish, so nothing is certain there.
