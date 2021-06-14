From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] usql: init at 0.9.1
Date: Mon, 14 Jun 2021 17:22:44 +0000
Message-ID: <126207.rc651137150@nixpkgs.nixlore.dev>
In-Reply-To: <126207.patch.b2cae371fe5a@nixpkgs.nixlore.dev>
References: <126207@nixpkgs.nixlore.dev> <126207.patch.b2cae371fe5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126207#discussion_r651137150
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/usql/default.nix b/pkgs/applications/misc/usql/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Universal command-line interface for SQL databases";
> +    homepage = "https://github.com/xo/usql";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ georgyo ];
> +    platforms = [ "x86_64-linux" ] ++ platforms.darwin;

Does this work on aarch64-darwin?
