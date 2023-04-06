From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/programs/dconf: redesign profiles
Date: Thu, 06 Apr 2023 20:25:14 +0000
Message-ID: <189099.rc1160226842@nixpkgs.nixlore.dev>
In-Reply-To: <189099.patch.0967cce18586@nixpkgs.nixlore.dev>
References: <189099@nixpkgs.nixlore.dev> <189099.patch.0967cce18586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189099#discussion_r1160226842
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -212,6 +217,8 @@ Available as [services.patroni](options.html#opt-services.patroni.enable).
>  - Emacs now uses the Lucid toolkit by default instead of GTK because of stability and compatibility issues.
>    Users who still wish to remain using GTK can do so by using `emacs-gtk`.
>  
> +- The option `programs.dconf.packages` has been removed, use `programs.dconf.profiles.user.databases` instead.

This can definitely be a mkRenamedOption
