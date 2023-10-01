From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix .desktop permissions in brave.nix
Date: Sun, 01 Oct 2023 21:23:54 +0000
Message-ID: <258477.c1742206349@nixpkgs.nixlore.dev>
In-Reply-To: <258477@nixpkgs.nixlore.dev>
References: <258477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258477#issuecomment-1742206349
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our standard hook is installing desktop files with 444 permission, see https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/copy-desktop-items.sh#L39

The executable bit is not required.
