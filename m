From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unvanquished: init at 0.52.0
Date: Mon, 12 Apr 2021 23:41:13 +0000
Message-ID: <118921.rc612021776@nixpkgs.nixlore.dev>
In-Reply-To: <118921.rc611218666@nixpkgs.nixlore.dev>
References: <118921@nixpkgs.nixlore.dev> <118921.rc611218666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118921#discussion_r612021776
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/unvanquished/net.unvanquished.Unvanquished.desktop b/pkgs/games/unvanquished/net.unvanquished.Unvanquished.desktop
> @@ -0,0 +1,11 @@
> +[Desktop Entry]

Does it not support PrefersNonDefaultGPU?

Its not like upstream changes their desktop file every release.

The reason to use nixpkgs functions is to reduce the amount of files in the repo and to make changes in nixpkgs easy. If we would need to patch every package when something little changes it is a ton of work and a function avoids that.
