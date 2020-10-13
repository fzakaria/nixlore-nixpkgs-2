From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Disabling gdm.autoSuspend still auto suspends
Date: Tue, 13 Oct 2020 10:17:58 +0000
Message-ID: <100390.c707642341@nixpkgs.nixlore.dev>
In-Reply-To: <100390@nixpkgs.nixlore.dev>
References: <100390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100390#issuecomment-707642341
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe it only touches the dconf profile in gdm, and sets these settings https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/display-managers/gdm.nix#L233. You probably still have those set in your actual session. See the OP of https://github.com/NixOS/nixpkgs/pull/63790#issue-291750039 for more details.
