From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maintainers: add serokell team, move various packages to it
Date: Mon, 10 May 2021 16:45:12 +0000
Message-ID: <122458.rc629513923@nixpkgs.nixlore.dev>
In-Reply-To: <122458.patch.8d89aa01d69c@nixpkgs.nixlore.dev>
References: <122458@nixpkgs.nixlore.dev> <122458.patch.8d89aa01d69c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122458#discussion_r629513923
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jetbrains/youtrack.nix b/pkgs/servers/jetbrains/youtrack.nix
> @@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
>  
>    meta = with lib; {
>      description = "Issue tracking and project management tool for developers";
> -    maintainers = with maintainers; [ yorickvp ];
> +    maintainers = with maintainers; teams.serokell.members;

```suggestion
    maintainers = teams.serokell.members;
```
