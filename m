From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tea: init at 0.7.0
Date: Sat, 13 Mar 2021 20:23:59 +0000
Message-ID: <116239.rc593796550@nixpkgs.nixlore.dev>
In-Reply-To: <116239.patch.6c61c8cad25a@nixpkgs.nixlore.dev>
References: <116239@nixpkgs.nixlore.dev> <116239.patch.6c61c8cad25a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116239#discussion_r593796550
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tea/default.nix b/pkgs/tools/misc/tea/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Gitea official CLI client";
> +    homepage    = "https://gitea.com/gitea/tea";
> +    license     = licenses.mit;
> +    platforms   = platforms.unix;

```suggestion
```

already set by buildGoModule
