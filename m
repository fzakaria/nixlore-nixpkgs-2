From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gopsuinfo: init at 0.1.1
Date: Mon, 15 Aug 2022 11:33:04 +0000
Message-ID: <185898.c1214911814@nixpkgs.nixlore.dev>
In-Reply-To: <185898@nixpkgs.nixlore.dev>
References: <185898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185898#issuecomment-1214911814
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not build on darwin. If upstream does not support darwin then set `meta.platforms = lib.platforms.linux;`. Otherwise either you can fix the build (not obvious to me how) or set `meta.broken = stdenv.isDarwin;`.
