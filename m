From: "holymonson" <holymonson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal-bootstrap.coreutils-musl: change pname to not break `nix-env`
Date: Wed, 11 Oct 2023 08:22:42 +0000
Message-ID: <259934.c1757105706@nixpkgs.nixlore.dev>
In-Reply-To: <259934@nixpkgs.nixlore.dev>
References: <259934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259934#issuecomment-1757105706
X-GitHub-Login: holymonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So prefix with bootstrap-

This will be better, but IMHO the best way is completely hidden from all-packages.nix. I'm not sure if it will interfere your work, merely hoping to prevent normal users messing up with bootstrap.
