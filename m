From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NIX_PATH not set after upgrade to 21.11 / 2.4 (single-user installation on ArchLinux)
Date: Wed, 15 Dec 2021 16:58:44 +0000
Message-ID: <149791.c994981716@nixpkgs.nixlore.dev>
In-Reply-To: <149791@nixpkgs.nixlore.dev>
References: <149791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149791#issuecomment-994981716
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My fix would solve another issue. With his fix you are telling nix to take a look at system-level installed channels not only user-level ones. So if that is your setup and this works for you than keep it like that :)
