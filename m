From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bottles: 2022.5.28-trento-3 -> 2022.7.28-brescia-2
Date: Sun, 17 Jul 2022 09:54:44 +0000
Message-ID: <181819.c1186463904@nixpkgs.nixlore.dev>
In-Reply-To: <181819@nixpkgs.nixlore.dev>
References: <181819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181819#issuecomment-1186463904
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From a quick look at AUR, our expression is also missing some deps:

- dconf
- hicolor-icon-theme (gnome icon theme is the replacement?)
- imagemagick
- gnutls
- pefile
- gvfs
- vulkan things

EDIT: As soon as I get will try to update this PR with the "missing" libs above.
