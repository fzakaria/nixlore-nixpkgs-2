From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ppp: 2.4.9 -> 2.5.0
Date: Mon, 01 May 2023 10:31:17 +0000
Message-ID: <217132.c1529560900@nixpkgs.nixlore.dev>
In-Reply-To: <217132@nixpkgs.nixlore.dev>
References: <217132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217132#issuecomment-1529560900
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sstp: doesn't have a new release yet but we can pull this patch https://gitlab.gnome.org/GNOME/network-manager-sstp/-/commit/852db07dc7d19c37e398d831410bd94c8659a210
fortisslvpn: probably https://gitlab.gnome.org/GNOME/NetworkManager-fortisslvpn/-/commit/084ef529c5fb816927ca54866f66b340265aa9f6 + https://gitlab.gnome.org/GNOME/NetworkManager-fortisslvpn/-/commit/8773f772d39f8eee6edc1fd2e5437c754ed41e1e
l2tp: 1.20.10 fixes building against 2.5.0 https://github.com/nm-l2tp/NetworkManager-l2tp/releases/tag/1.20.10
