From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddev: init at 1.22.1
Date: Fri, 18 Aug 2023 19:48:25 +0000
Message-ID: <250017.rc1298816710@nixpkgs.nixlore.dev>
In-Reply-To: <250017.patch.7e759ca7ddf5@nixpkgs.nixlore.dev>
References: <250017@nixpkgs.nixlore.dev> <250017.patch.7e759ca7ddf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250017#discussion_r1298816710
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/ddev/default.nix b/pkgs/applications/virtualization/ddev/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Docker-based local PHP+Node.js web development environments";
> +    homepage = "https://ddev.com/";
> +    license = licenses.asl20;
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [ star-szr ];
> +  };

Don't forget to add `meta.mainProgram`.
