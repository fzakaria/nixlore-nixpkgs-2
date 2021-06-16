From: "georgyo" <georgyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] usql: init at 0.9.1
Date: Wed, 16 Jun 2021 12:21:48 +0000
Message-ID: <126207.rc652634414@nixpkgs.nixlore.dev>
In-Reply-To: <126207.rc651137150@nixpkgs.nixlore.dev>
References: <126207@nixpkgs.nixlore.dev> <126207.rc651137150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126207#discussion_r652634414
X-GitHub-Login: georgyo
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

I don't have a way to test it, but most likely not. Changed it to be only x86_64-darwin.
