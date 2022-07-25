From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ithc: init at unstable-2022-06-07
Date: Mon, 25 Jul 2022 19:21:56 +0000
Message-ID: <181330.rc929220658@nixpkgs.nixlore.dev>
In-Reply-To: <181330.rc928787904@nixpkgs.nixlore.dev>
References: <181330@nixpkgs.nixlore.dev> <181330.rc928787904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181330#discussion_r929220658
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ithc/default.nix b/pkgs/os-specific/linux/ithc/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  installFlags = [ "INSTALL_MOD_PATH=${placeholder "out"}" ];
> +
> +  meta = with lib; {
> +    description = "Linux driver for Intel Touch Host Controller";
> +    homepage = "https://github.com/quo/ithc-linux";
> +    license = licenses.publicDomain;
> +    maintainers = with maintainers; [ aacebedo ];

corrected. I tried to run `nixpkgs-review pr 181330` on my side but it kept trying to build the broken package even with the directive. I thought it would it would skip them after the modification.
