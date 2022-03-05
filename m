From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts/remove-old-aliases.py: ignore lines which have 'preserve, reason:' in them
Date: Sat, 05 Mar 2022 15:12:29 +0000
Message-ID: <162511.c1059781016@nixpkgs.nixlore.dev>
In-Reply-To: <162511@nixpkgs.nixlore.dev>
References: <162511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162511#issuecomment-1059781016
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"keep" is quite a common string, and this seems to me like it would end up accidentally keeping the aliases for e.g. `keepassx-reboot`
