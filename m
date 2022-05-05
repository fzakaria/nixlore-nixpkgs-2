From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update some low-key fdo packages
Date: Thu, 05 May 2022 08:16:59 +0000
Message-ID: <171071.c1118287771@nixpkgs.nixlore.dev>
In-Reply-To: <171071@nixpkgs.nixlore.dev>
References: <171071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171071#issuecomment-1118287771
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I forgot about this. @jtojnar I think we might need to disable the atime test, it checks whether a filesystem is mounted with `noatime` but that won't be exposed on a ZFS pool with `atime=off`. That seems not great in specifically a nix context.
