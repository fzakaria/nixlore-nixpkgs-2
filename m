From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmo: init at 0.18.4
Date: Tue, 11 Jun 2024 21:38:41 +0000
Message-ID: <257247.rc1635508281@nixpkgs.nixlore.dev>
In-Reply-To: <257247.patch.fe25f0bf9120@nixpkgs.nixlore.dev>
References: <257247@nixpkgs.nixlore.dev> <257247.patch.fe25f0bf9120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257247#discussion_r1635508281
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cosmo/default.nix b/pkgs/development/tools/cosmo/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    '';
> +
> +    meta = with lib; {
> +      description = "Leverage the power and flexibility of WebAssembly. Take your ideas from concept to deployed anywhere, at scale, in minutes.";
> +      homepage = "https://cosmonic.com/";
> +      license = licenses.unfree;
> +      maintainers = with maintainers; [rvolosatovs];
> +      platforms = with platforms; linux ++ darwin ++ windows;

platforms has a lot more systems strings than what you have hashes for
