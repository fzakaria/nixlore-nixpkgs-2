From: "davegallant" <davegallant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infracost: init at 0.9.1
Date: Fri, 18 Jun 2021 16:08:56 +0000
Message-ID: <127365.rc654545037@nixpkgs.nixlore.dev>
In-Reply-To: <127365.rc654539681@nixpkgs.nixlore.dev>
References: <127365@nixpkgs.nixlore.dev> <127365.rc654539681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127365#discussion_r654545037
X-GitHub-Login: davegallant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/infracost/default.nix b/pkgs/tools/misc/infracost/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  checkPhase = "make test";
> +
> +  meta = with lib; {
> +    description = "Cloud cost estimates for Terraform in your CLI and pull requests 💰📉";
> +    homepage = "https://github.com/infracost/infracost";
> +    license = [ licenses.asl20 ];
> +    maintainers = [ maintainers.davegallant ];
> +    platforms = platforms.unix;

Why remove platforms?
