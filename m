From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phira: init at 0.3.3
Date: Thu, 08 Jun 2023 13:30:41 +0000
Message-ID: <236648.rc1223047897@nixpkgs.nixlore.dev>
In-Reply-To: <236648.patch.584b622eae35@nixpkgs.nixlore.dev>
References: <236648@nixpkgs.nixlore.dev> <236648.patch.584b622eae35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236648#discussion_r1223047897
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/phira/default.nix b/pkgs/games/phira/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +      "miniquad-0.3.15" = "sha256-enX7pJgRX2OQ7PX2SAKhzU/xoB/tT3WzS4OkEmgmPOA=";
> +      "phira-mp-client-0.1.0" = "sha256-nMmr5An13zdSUBW/tUz1q8mHWXTiV+buWcBM05DBpQQ=";
> +      "sasa-0.1.0" = "sha256-NI1e3chagF//h6hwDckU1qOPkG1V7abxa5mVws4Uvfw=";
> +    };
> +  };
> +
> +  postPatch = ''
> +    cp ${cargoLock.lockFile} Cargo.lock

`Cargo.lock` has been added on main, maybe we can use more recent revision
