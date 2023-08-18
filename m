From: "star-szr" <star-szr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddev: init at 1.22.1
Date: Fri, 18 Aug 2023 20:03:26 +0000
Message-ID: <250017.rc1298826617@nixpkgs.nixlore.dev>
In-Reply-To: <250017.rc1298816710@nixpkgs.nixlore.dev>
References: <250017@nixpkgs.nixlore.dev> <250017.rc1298816710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250017#discussion_r1298826617
X-GitHub-Login: star-szr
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

Thanks for the review!
