From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autotiling-rs: init at 0.1.3
Date: Sat, 23 Jul 2022 12:26:53 +0000
Message-ID: <182537.rc928117970@nixpkgs.nixlore.dev>
In-Reply-To: <182537.rc928112211@nixpkgs.nixlore.dev>
References: <182537@nixpkgs.nixlore.dev> <182537.rc928112211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182537#discussion_r928117970
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/autotiling-rs/default.nix b/pkgs/misc/autotiling-rs/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  cargoHash = "sha256-wot5GKBA2TBrA/jnWD0eypPRqUodmk/TJlYJMl3/gm4=";
> +
> +  meta = with lib; {
> +    description = "Autotiling for sway (and possibly i3)";
> +    homepage = "https://github.com/ammgws/autotiling-rs";
> +    license = licenses.mit;
> +    platforms = platforms.linux;
> +    maintainers = with mainterners; [ dit7ya ];

Thanks. Fixed it.
