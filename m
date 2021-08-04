From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Wed, 04 Aug 2021 13:25:06 +0000
Message-ID: <119719.rc682612678@nixpkgs.nixlore.dev>
In-Reply-To: <119719.patch.22ecb14d70e3@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.patch.22ecb14d70e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r682612678
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/seahub/default.nix b/pkgs/development/python-modules/seahub/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/haiwen/seahub";
> +    description = "The web end of seafile server";
> +    license = lib.licenses.asl20;
> +    platforms = lib.platforms.linux;
> +    maintainers = with lib.maintainers; [ greizgh schmittlauch ];

```suggestion
  meta = with lib; {
    homepage = "https://github.com/haiwen/seahub";
    description = "The web end of seafile server";
    license = licenses.asl20;
    platforms = platforms.linux;
    maintainers = with maintainers; [ greizgh schmittlauch ];
```
