From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] groff: 1.22.4 -> 1.23.0
Date: Mon, 10 Jul 2023 22:02:00 +0000
Message-ID: <241870.c1629791205@nixpkgs.nixlore.dev>
In-Reply-To: <241870@nixpkgs.nixlore.dev>
References: <241870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241870#issuecomment-1629791205
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would explain why man-db builds on Darwin. It doesn’t do any checks.

https://github.com/NixOS/nixpkgs/blob/83cbd8d70b687db852218a4ff1d727e3c9cbabd5/pkgs/tools/misc/man-db/default.nix#L82
