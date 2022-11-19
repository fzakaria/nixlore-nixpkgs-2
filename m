From: "athre0z" <athre0z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitui: 0.21.0 -> 0.22.0
Date: Sat, 19 Nov 2022 19:32:42 +0000
Message-ID: <201950.c1320953825@nixpkgs.nixlore.dev>
In-Reply-To: <201950@nixpkgs.nixlore.dev>
References: <201950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201950#issuecomment-1320953825
X-GitHub-Login: athre0z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As suspected, this was indeed caused by the `.cargo/config` added in https://github.com/extrawurst/gitui/commit/a172b184284f448819f74fa968ef3677c8d297d0. I added a directive to simply delete this file: it is not required on Nix, even when cross-compiling the application.
