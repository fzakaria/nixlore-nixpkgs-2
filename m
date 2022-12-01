From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-desktop-portal-validate-icon re-runs itself in sandbox using unwrapped binary
Date: Thu, 01 Dec 2022 15:12:58 +0000
Message-ID: <203506.c1333917568@nixpkgs.nixlore.dev>
In-Reply-To: <203506@nixpkgs.nixlore.dev>
References: <203506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203506#issuecomment-1333917568
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be as per https://github.com/NixOS/nixpkgs/blob/9121a522fdc31fb108e1e98ab66688eccc74cb53/pkgs/development/libraries/flatpak/fix-icon-validation.patch#L18 and as demonstrated by https://github.com/NixOS/nixpkgs/blob/9121a522fdc31fb108e1e98ab66688eccc74cb53/pkgs/development/libraries/xdg-desktop-portal/default.nix#L98-L101
