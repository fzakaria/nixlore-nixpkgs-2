From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgadmin4: init at 6.3
Date: Thu, 13 Jan 2022 12:54:06 +0000
Message-ID: <154764.rc783930333@nixpkgs.nixlore.dev>
In-Reply-To: <154764.r851662817@nixpkgs.nixlore.dev>
References: <154764@nixpkgs.nixlore.dev> <154764.r851662817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154764#discussion_r783930333
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/httpagentparser/default.nix b/pkgs/development/python-modules/httpagentparser/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = "https://pypi.org/project/httpagentparser/";
> +    description = "Extracts OS Browser etc information from http user agent string";
> +    license = licenses.mit;
> +    platforms = platforms.all;

```suggestion
```
