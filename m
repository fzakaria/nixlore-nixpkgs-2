From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwaku: init at 0.16.0
Date: Mon, 06 Mar 2023 22:11:37 +0000
Message-ID: <193679.rc1127090092@nixpkgs.nixlore.dev>
In-Reply-To: <193679.rc1126881609@nixpkgs.nixlore.dev>
References: <193679@nixpkgs.nixlore.dev> <193679.rc1126881609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193679#discussion_r1127090092
X-GitHub-Login: jakubgs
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

What do you mean? I selected those based on platforms we test for an know are genuinely stable.
