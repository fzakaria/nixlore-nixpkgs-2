From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uplosi: init at 0.1.1
Date: Thu, 12 Oct 2023 23:24:49 +0000
Message-ID: <259947.rc1357548640@nixpkgs.nixlore.dev>
In-Reply-To: <259947.patch.e01df89bb3e9@nixpkgs.nixlore.dev>
References: <259947@nixpkgs.nixlore.dev> <259947.patch.e01df89bb3e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259947#discussion_r1357548640
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/uplosi/package.nix b/pkgs/by-name/up/uplosi/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +, buildGo121Module
> +}:
> +let
> +  version = "0.1.1";
> +  pname = "uplosi";
> +in
> +buildGo121Module {
> +  inherit pname version;

```suggestion

buildGo121Module rec {
  pname = "uplosi";
  version = "0.1.1";
```
