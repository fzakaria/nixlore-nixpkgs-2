From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astral: init at 5.7.1
Date: Mon, 30 May 2022 15:11:36 +0000
Message-ID: <175477.rc884924110@nixpkgs.nixlore.dev>
In-Reply-To: <175477.patch.376897ced34b@nixpkgs.nixlore.dev>
References: <175477@nixpkgs.nixlore.dev> <175477.patch.376897ced34b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175477#discussion_r884924110
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/astral/default.nix b/pkgs/applications/science/biology/astral/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +, jre8
> +,zip
> +}:
> +let
> +  jdk=jdk8;
> +  jre=jre8;
> +in
> +stdenv.mkDerivation rec {

If this is java does it need compilers?

```suggestion
stdenvNoCC.mkDerivation rec {
```
