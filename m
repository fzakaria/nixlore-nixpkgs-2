From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] draft: hunter: init at 1.3.5
Date: Fri, 27 Nov 2020 01:55:23 +0000
Message-ID: <99898.rc531330229@nixpkgs.nixlore.dev>
In-Reply-To: <99898.patch.fa1b702455dc@nixpkgs.nixlore.dev>
References: <99898@nixpkgs.nixlore.dev> <99898.patch.fa1b702455dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99898#discussion_r531330229
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hunter/default.nix b/pkgs/applications/misc/hunter/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  cargoSha256 = "18ycj1f310s74gkjz2hh4dqzjb3bnxm683968l1cbxs7gq20jzx6";
> +
> +  meta = with stdenv.lib; {
> +    description = "The fastest file manager in the galaxy!";
> +    homepage = "https://github.com/rabite0/hunter";
> +    license = licenses.wtfpl;
> +    maintainers = [ maintainers.magnetophon ];

```suggestion
    maintainers = with maintainers; [ magnetophon ];
```
