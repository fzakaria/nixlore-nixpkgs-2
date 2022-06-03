From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] healthchecks: init at 2.2.1
Date: Fri, 03 Jun 2022 11:00:08 +0000
Message-ID: <175919.rc888842257@nixpkgs.nixlore.dev>
In-Reply-To: <175919.patch.cccdb0558d69@nixpkgs.nixlore.dev>
References: <175919@nixpkgs.nixlore.dev> <175919.patch.cccdb0558d69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175919#discussion_r888842257
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cron-descriptor/default.nix b/pkgs/development/python-modules/cron-descriptor/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    pep8-naming
> +  ];
> +
> +  meta = with lib; {
> +    description = "A Python library that converts cron expressions into human readable strings.";
> +    homepage = "https://github.com/Salamek/cron-descriptor";
> +    license = licenses.mit;
> +    platforms = platforms.unix;

```suggestion
```
