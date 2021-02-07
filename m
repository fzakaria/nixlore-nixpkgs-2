From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: cleanup Adobe Flash Player
Date: Sun, 07 Feb 2021 22:39:43 +0000
Message-ID: <112335.rc571711691@nixpkgs.nixlore.dev>
In-Reply-To: <112335.patch.ecaefda84a41@nixpkgs.nixlore.dev>
References: <112335@nixpkgs.nixlore.dev> <112335.patch.ecaefda84a41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112335#discussion_r571711691
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -650,7 +650,6 @@
>    ./services/networking/fireqos.nix
>    ./services/networking/firewall.nix
>    ./services/networking/flannel.nix
> -  ./services/networking/flashpolicyd.nix

We'll need release notes changes for the removal of the module.

(And also for every other changes at once as a highlight of the release I guess.)
