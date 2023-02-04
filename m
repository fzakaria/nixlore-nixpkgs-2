From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] miriway: init at unstable-2022-12-18
Date: Sat, 04 Feb 2023 01:00:07 +0000
Message-ID: <212199.rc1096425848@nixpkgs.nixlore.dev>
In-Reply-To: <212199.rc1096413861@nixpkgs.nixlore.dev>
References: <212199@nixpkgs.nixlore.dev> <212199.rc1096413861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212199#discussion_r1096425848
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/miriway/default.nix b/pkgs/applications/window-managers/miriway/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    mir
> +    libxkbcommon
> +  ];
> +
> +  passthru = {
> +    updateScript = unstableGitUpdater { };
> +    providedSessions = [ "miriway" ];
> +    tests.vm = nixosTests.miriway;

Agree, will change.
