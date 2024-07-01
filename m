From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Kdenlive/mlt: enable glaxnimate to add vectorial animations
Date: Mon, 01 Jul 2024 16:19:19 +0000
Message-ID: <209941.c2200567898@nixpkgs.nixlore.dev>
In-Reply-To: <209941@nixpkgs.nixlore.dev>
References: <209941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209941#issuecomment-2200567898
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, the latest version works with Qt6. Compile with:
```
nix-build -A kdePackages.kdenlive
```
