From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/user-groups: fix environment.profiles using parameter expansion
Date: Fri, 13 Oct 2023 02:01:52 +0000
Message-ID: <260764.c1760653603@nixpkgs.nixlore.dev>
In-Reply-To: <260764@nixpkgs.nixlore.dev>
References: <260764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260764#issuecomment-1760653603
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~adding `XDG_STATE_HOME` here would fix it assuming `XDG_STATE_HOME` is set~~
https://github.com/NixOS/nixpkgs/blob/3db1fb78e0766f7e037040c9dad27acb8dc8747c/nixos/modules/config/system-environment.nix#L75

NVM those variables are read from the user's passwd entry.
