From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5-packages.nix: consistently make all libraries with same qt5 version
Date: Mon, 11 Jan 2021 08:07:03 +0000
Message-ID: <102168.c757689907@nixpkgs.nixlore.dev>
In-Reply-To: <102168@nixpkgs.nixlore.dev>
References: <102168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102168#issuecomment-757689907
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR broke eval on staging because fcitx-qt5 is no longer available. https://github.com/NixOS/nixpkgs/commit/2e9c639cb2a7ddf74956da2a945f8c9420f51297#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22L15904
