From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/legit: init
Date: Tue, 23 May 2023 16:06:55 +0000
Message-ID: <233619.rc1202631138@nixpkgs.nixlore.dev>
In-Reply-To: <233619.patch.bb74cd2822a7@nixpkgs.nixlore.dev>
References: <233619@nixpkgs.nixlore.dev> <233619.patch.bb74cd2822a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233619#discussion_r1202631138
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/legit-web/default.nix b/pkgs/applications/version-management/legit-web/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    cp -r $src/templates/* $out/lib/${pname}/templates
> +    cp -r $src/static/* $out/lib/${pname}/static
> +  '';
> +
> +  meta = {
> +    description = "Web frontend for git";
> +    homepage = "https://github.com/icyphox/legit";
> +    license = licenses.mit;

```suggestion
    license = lib.licenses.mit;
```
