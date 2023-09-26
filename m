From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplex-chat-desktop: init at 5.3.1
Date: Tue, 26 Sep 2023 15:58:02 +0000
Message-ID: <256615.rc1337447875@nixpkgs.nixlore.dev>
In-Reply-To: <256615.r1644655468@nixpkgs.nixlore.dev>
References: <256615@nixpkgs.nixlore.dev> <256615.r1644655468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256615#discussion_r1337447875
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

This entry can be removed now, as `by-name` imports packages automatically based on its directory structure :)
