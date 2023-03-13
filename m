From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwaku: init at 0.16.0
Date: Mon, 13 Mar 2023 21:49:52 +0000
Message-ID: <193679.rc1134651580@nixpkgs.nixlore.dev>
In-Reply-To: <193679.rc1126881609@nixpkgs.nixlore.dev>
References: <193679@nixpkgs.nixlore.dev> <193679.rc1126881609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193679#discussion_r1134651580
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/nwaku/default.nix b/pkgs/tools/security/nwaku/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +      It provides privacy-preserving capabilities, such as sender anonymity,
> +      metadata protection and unlinkability to personally identifiable information.
> +      Designed for generalized messaging, enabling human-to-human, machine-to-machine or hybrid communication.
> +    '';
> +    branch = "master";
> +    license = with licenses; [ asl20 mit ];
> +    maintainers = with maintainers; [ jakubgs ];
> +    platforms = with platforms; x86_64 ++ arm ++ aarch64;

meta.platforms is more nixpkgs specific and is most important for hydra. Usually we use platforms.linux, platforms.darwin or platforms.unix.
