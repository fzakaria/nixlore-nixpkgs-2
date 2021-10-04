From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc: add 'wrapGAppsHook' to fix FileChooser error (see also: https://github.com/NixOS/nixpkgs/issues/111368)
Date: Mon, 04 Oct 2021 12:21:04 +0000
Message-ID: <140470.c933430018@nixpkgs.nixlore.dev>
In-Reply-To: <140470@nixpkgs.nixlore.dev>
References: <140470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140470#issuecomment-933430018
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, that's interesting, KeepassXC is not a GTK application, however apparently it's possible to configure Qt applications to use GTK with `QT_QPA_PLATFORMTHEME=gtk3`. That has interesting implications for all Qt applications in Nixpkgs.
