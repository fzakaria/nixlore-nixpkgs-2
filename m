From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pgadmin4: init at 5.4
Date: Mon, 05 Jul 2021 22:13:02 +0000
Message-ID: <128986.rc664141248@nixpkgs.nixlore.dev>
In-Reply-To: <128986.patch.ecfae0fb448c@nixpkgs.nixlore.dev>
References: <128986@nixpkgs.nixlore.dev> <128986.patch.ecfae0fb448c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128986#discussion_r664141248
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
