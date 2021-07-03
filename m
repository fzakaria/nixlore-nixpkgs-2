From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland-scanner: use for nativeBuildInputs
Date: Sat, 03 Jul 2021 17:50:06 +0000
Message-ID: <129151.c873444536@nixpkgs.nixlore.dev>
In-Reply-To: <129151@nixpkgs.nixlore.dev>
References: <129151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129151#issuecomment-873444536
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@berbiche ok, it would be good to know if `wshowkeys` is broken. This PR shouldn't have any effect on that though (only the hashes of the Nix store paths should change so the build results remain (almost) unchanged).
