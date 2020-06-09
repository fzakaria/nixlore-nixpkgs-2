From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/users-groups:_Use_user_name_not_attribute?= =?utf-8?q?_name_for_/etc/profiles/=E2=80=A6?=
Date: Tue, 09 Jun 2020 17:23:01 +0000
Message-ID: <89951.c641460142@nixpkgs.nixlore.dev>
In-Reply-To: <89951@nixpkgs.nixlore.dev>
References: <89951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89951#issuecomment-641460142
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a strong opinion on this, but have the question: is the canonical-according-to-Nix name the attribute name, or is it the string in the option? I would say attribute name, which makes the current behavior correct.
