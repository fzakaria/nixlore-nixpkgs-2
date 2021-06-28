From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove knl as maintainer for oauth2_proxy
Date: Mon, 28 Jun 2021 08:21:31 +0000
Message-ID: <128483.rc659578022@nixpkgs.nixlore.dev>
In-Reply-To: <128483.patch.3a637a881e86@nixpkgs.nixlore.dev>
References: <128483@nixpkgs.nixlore.dev> <128483.patch.3a637a881e86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128483#discussion_r659578022
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/oauth2-proxy/default.nix b/pkgs/servers/oauth2-proxy/default.nix
> @@ -20,6 +20,6 @@ buildGoModule rec {
>      description = "A reverse proxy that provides authentication with Google, Github, or other providers";
>      homepage = "https://github.com/oauth2-proxy/oauth2-proxy/";
>      license = licenses.mit;
> -    maintainers = with maintainers; teams.serokell.members ++ [ knl ];
> +    maintainers = maintainers.teams.serokell.members;

```suggestion
    maintainers = teams.serokell.members;
```
