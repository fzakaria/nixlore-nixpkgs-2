From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emulationstation-de: init at 1.2.6
Date: Sat, 10 Dec 2022 22:44:44 +0000
Message-ID: <205140.rc1045145387@nixpkgs.nixlore.dev>
In-Reply-To: <205140.patch.d9fe904a1453@nixpkgs.nixlore.dev>
References: <205140@nixpkgs.nixlore.dev> <205140.patch.d9fe904a1453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205140#discussion_r1045145387
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/emulationstation-de/default.nix b/pkgs/applications/emulators/emulationstation-de/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitLab {
> +    owner  = "es-de";
> +    repo   = "emulationstation-de";
> +    rev    = "v${version}";
> +    sha256 = "BiQnHtcKheEhwp0KKy9BCDIuZuAjmS8tWNyNw4nl5Fk=";
> +  };
> +
> +  patches = [ ./es-find-rules.patch ];

Rename the patch to a more helpful filename, like `001-add-nixpkgs-cores-directory.diff`.
