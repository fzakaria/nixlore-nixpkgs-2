From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgadmin4: init at 6.3
Date: Wed, 23 Feb 2022 08:57:06 +0000
Message-ID: <154764.rc812673528@nixpkgs.nixlore.dev>
In-Reply-To: <154764.rc783933436@nixpkgs.nixlore.dev>
References: <154764@nixpkgs.nixlore.dev> <154764.rc783933436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154764#discussion_r812673528
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
> @@ -0,0 +1,152 @@
> [...]
> +    pillow
> +    pyotp
> +  ];
> +
> +  # pgadmin offers a wide range of tests in web/regression
> +  # unfortunately most of them require a PostgresServer in the
> +  # test environment. Also, the data and log directories need
> +  # to exist in the test environment.

Hi @SuperSandro2000 
I added the test suite which runs all python related tests. I'd love to have your feedback on them :+1:
