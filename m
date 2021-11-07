From: "Scriptkiddi" <Scriptkiddi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add stateDir type
Date: Sun, 07 Nov 2021 10:46:50 +0000
Message-ID: <141730.c962587860@nixpkgs.nixlore.dev>
In-Reply-To: <141730@nixpkgs.nixlore.dev>
References: <141730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141730#issuecomment-962587860
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I know, leads path to moving the dir into the nix store which is not desired in this case. As the dir needs to be writable.
