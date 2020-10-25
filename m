From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi-calc: 1.8 -> 1.9
Date: Sun, 25 Oct 2020 13:27:25 +0000
Message-ID: <101646.r516359062@nixpkgs.nixlore.dev>
In-Reply-To: <101646@nixpkgs.nixlore.dev>
References: <101646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101646#pullrequestreview-516359062
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can you remove platforms darwin? Rofi does not build/work on darwin either which makes this fail to build. See https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/rofi/default.nix#L34
