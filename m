From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: move default module location logic to `eval-config.nix`
Date: Tue, 15 Jun 2021 12:15:47 +0000
Message-ID: <126769.c861448313@nixpkgs.nixlore.dev>
In-Reply-To: <126769@nixpkgs.nixlore.dev>
References: <126769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126769#issuecomment-861448313
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prevously, authors of the flake have decided to expend the extra effort not to add `nixosSystem` to the normal nixpkgs lib, but only to the flake lib. For this reason, it would seem that it was their intent not to add this function to `lib` anywhere else.

I would like to know why this decision was made. Without knowing why, I can't decide whether this change is good, or whether it should be simplified by just adding it to `lib/default.nix`, which may be more consistent and useful.
