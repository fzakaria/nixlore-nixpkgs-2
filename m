From: "unrooted" <unrooted@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godspeed: init at unstable-2021-08-27
Date: Sun, 19 Dec 2021 17:17:43 +0000
Message-ID: <151342.rc771977539@nixpkgs.nixlore.dev>
In-Reply-To: <151342.patch.809fe376a72c@nixpkgs.nixlore.dev>
References: <151342@nixpkgs.nixlore.dev> <151342.patch.809fe376a72c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151342#discussion_r771977539
X-GitHub-Login: unrooted
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/godspeed/default.nix b/pkgs/tools/networking/godspeed/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    mv $out/bin/GodSpeed $out/bin/${pname}
> +  '';
> +
> +  meta = with lib; {
> +    description = "Manager for reverse shells";
> +    homepage = "https://github.com/redcode-labs/GodSpeed";
> +    license = with licenses; [ mit ];
> +    maintainers = with maintainers; [ fab ];

I'd just add our RCL team as maintainers as well, rest looks good for me 👍🏻
`++ teams.redcodelabs.members;`
