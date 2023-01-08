From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zxfer: init at 1.1.7
Date: Sun, 08 Jan 2023 03:49:21 +0000
Message-ID: <208338.rc1064077913@nixpkgs.nixlore.dev>
In-Reply-To: <208338.patch.72d43ddf5280@nixpkgs.nixlore.dev>
References: <208338@nixpkgs.nixlore.dev> <208338.patch.72d43ddf5280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208338#discussion_r1064077913
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/zxfer/default.nix b/pkgs/applications/system/zxfer/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +      gnugrep
> +      gnused
> +      openssh
> +    ];
> +    fake.external = [
> +      "kldload"
> +      "kldstat"
> +      "svcadm"

Maybe good to note why these aren't available in a way that helps clarify if they're actionable later?
- Security wrappers? 
- Not packaged yet?
- Unpackageble? (proprietary system commands? etc.)
