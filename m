From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-themes-extra: Make gtk2 dependency optional
Date: Sun, 19 Dec 2021 21:45:38 +0000
Message-ID: <151290.c997466675@nixpkgs.nixlore.dev>
In-Reply-To: <151290@nixpkgs.nixlore.dev>
References: <151290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151290#issuecomment-997466675
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually, another motivation for me is that lightdm depends on this package and therefore pulls gtk2 into my system.

with this change, one could easily avoid gtk2 as a dependency
