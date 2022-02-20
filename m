From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skeema: init at 1.7.0
Date: Sun, 20 Feb 2022 11:06:26 +0000
Message-ID: <157362.rc810608097@nixpkgs.nixlore.dev>
In-Reply-To: <157362.rc810548872@nixpkgs.nixlore.dev>
References: <157362@nixpkgs.nixlore.dev> <157362.rc810548872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157362#discussion_r810608097
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/skeema/default.nix b/pkgs/tools/system/skeema/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  checkFlags = [ "-short" ];
> +
> +  meta = with lib; {
> +    description = "Declarative pure-SQL schema management for MySQL and MariaDB";
> +    homepage = "https://skeema.io/";
> +    license = licenses.asl20;
> +    platforms = platforms.linux ++ platforms.darwin;

My bad. This should be stated in the manual.
