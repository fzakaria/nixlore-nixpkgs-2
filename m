From: "MrMebelMan" <MrMebelMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ORY Kratos: init at v0.6.0-alpha.1
Date: Wed, 05 May 2021 07:35:31 +0000
Message-ID: <121706.rc626329444@nixpkgs.nixlore.dev>
In-Reply-To: <121706.rc626135672@nixpkgs.nixlore.dev>
References: <121706@nixpkgs.nixlore.dev> <121706.rc626135672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121706#discussion_r626329444
X-GitHub-Login: MrMebelMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kratos/default.nix b/pkgs/applications/misc/kratos/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +       test/e2e/run.sh
> +       script/testenv.sh
> +       script/test-envs.sh
> +       persistence/sql/migratest/update_fixtures.sh
> +    )
> +    for i in "''${files[@]}"; do
> +      patchShebangs "$i"
> +    done

I like the multiple paths option, thank you.
