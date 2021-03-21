From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bearssl: init at 0.6 & s6-networking bearssl backend
Date: Sun, 21 Mar 2021 22:48:19 +0000
Message-ID: <117136.rc598350834@nixpkgs.nixlore.dev>
In-Reply-To: <117136.rc598328080@nixpkgs.nixlore.dev>
References: <117136@nixpkgs.nixlore.dev> <117136.rc598328080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117136#discussion_r598350834
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/bearssl/default.nix b/pkgs/development/libraries/bearssl/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +        possibly from third parties.
> +    '';
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.all;
> +    maintainers = [ lib.maintainers.Profpatsch ];
> +  };
> +
> +}

Should I do them for you after this is merged?
