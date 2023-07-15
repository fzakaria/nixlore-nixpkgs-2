From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pidgin: put packages in a different scope
Date: Sat, 15 Jul 2023 17:31:51 +0000
Message-ID: <243679.rc1264507158@nixpkgs.nixlore.dev>
In-Reply-To: <243679.rc1264499615@nixpkgs.nixlore.dev>
References: <243679@nixpkgs.nixlore.dev> <243679.rc1264499615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243679#discussion_r1264507158
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/pidgin-packages.nix b/pkgs/top-level/pidgin-packages.nix

To create the scope, right now you're doing an ad hoc solution while we have makeScope for creating scopes
