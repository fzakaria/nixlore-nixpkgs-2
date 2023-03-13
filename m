From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add phpExtensions{ssh2,msgpack}
Date: Mon, 13 Mar 2023 06:40:04 +0000
Message-ID: <220814.rc1133492424@nixpkgs.nixlore.dev>
In-Reply-To: <220814.rc1133470484@nixpkgs.nixlore.dev>
References: <220814@nixpkgs.nixlore.dev> <220814.rc1133470484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220814#discussion_r1133492424
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/ssh2/default.nix b/pkgs/development/php-packages/ssh2/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +
> +  meta = with lib; {
> +      changelog = "https://pecl.php.net/package-info.php?package=ssh2&version=${version}";
> +      description = "PHP bindings for the libssh2 library";
> +      license = licenses.php301;
> +      homepage = "https://github.com/php/pecl-networking-ssh2";
> +      maintainers = teams.php.members ++ [ maintainers.ostrolucky ];
> +    };

(This is to address the failure of `Checking EditorConfig / tests (pull_request_target) Failing after 2s`)
