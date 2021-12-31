From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu-shepherd: init at 0.8.1
Date: Fri, 31 Dec 2021 18:18:46 +0000
Message-ID: <152982.rc777041966@nixpkgs.nixlore.dev>
In-Reply-To: <152982@nixpkgs.nixlore.dev>
References: <152982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152982#discussion_r777041966
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/gnu_shepherd/default.nix b/pkgs/misc/gnu_shepherd/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  ];
> +
> +  buildInputs = [ guile ];
> +  nativeBuildInputs = [ pkg-config guile ];
> +
> +  meta = with lib; {
> +    homepage = "https://www.gnu.org/software/shepherd/";
> +    description = "The GNU Daemon Shepherd or GNU Shepherd, formerly known as GNU dmd, is a service manager that looks after the herd of system services";

```suggestion
    description = "Service manager that looks after the herd of system services";
```
