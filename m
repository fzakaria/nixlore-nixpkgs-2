From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi: NixOS drun desktop entry paths fixed
Date: Mon, 16 May 2022 09:10:28 +0000
Message-ID: <92264.r973616172@nixpkgs.nixlore.dev>
In-Reply-To: <92264@nixpkgs.nixlore.dev>
References: <92264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92264#pullrequestreview-973616172
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't think XDG_DATA_DIRS must be patched at package level, but should be solved at OS level (or HomeManager-level on non-NixOS), because it's not only rofi that has a problem with data dirs, but potentially all graphical apps (that use icons, fonts, ...).
