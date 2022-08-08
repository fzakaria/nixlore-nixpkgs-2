From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.mailchecker: 4.1.18 -> 5.0.0
Date: Mon, 08 Aug 2022 19:40:34 +0000
Message-ID: <185353.c1208533929@nixpkgs.nixlore.dev>
In-Reply-To: <185353@nixpkgs.nixlore.dev>
References: <185353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185353#issuecomment-1208533929
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review runs fine on NixOS 22.05 Linux 64.

python-benedict fails to build because it requires a fixed version of mailchecker. Will fix this in a separate PR.
