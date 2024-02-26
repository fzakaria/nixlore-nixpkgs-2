From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncoid: set PrivateUsers=false for zfs 2.2.0
Date: Mon, 26 Feb 2024 11:51:37 +0000
Message-ID: <245333.c1963965148@nixpkgs.nixlore.dev>
In-Reply-To: <245333@nixpkgs.nixlore.dev>
References: <245333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245333#issuecomment-1963965148
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out that disabling `PrivateUsers=` was done in https://github.com/NixOS/nixpkgs/pull/265543 and the problem reported upstream in https://github.com/openzfs/zfs/issues/15902.
