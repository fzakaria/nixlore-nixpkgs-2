From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] errcheck: 1.6.0 -> unstable-2022-03-26
Date: Fri, 08 Apr 2022 14:10:11 +0000
Message-ID: <167423.rc846152327@nixpkgs.nixlore.dev>
In-Reply-To: <167423.patch.13dedcf76ee7@nixpkgs.nixlore.dev>
References: <167423@nixpkgs.nixlore.dev> <167423.patch.13dedcf76ee7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167423#discussion_r846152327
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/errcheck/default.nix b/pkgs/development/tools/errcheck/default.nix
> @@ -2,22 +2,24 @@
> [...]
>    meta = with lib; {
> -    description = "Program for checking for unchecked errors in go programs";
> +    description = "Checks for unchecked errors in go programs";
>      homepage = "https://github.com/kisielk/errcheck";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ kalbasit ];
> +    maintainers = with maintainers; [ kalbasit SuperSandro2000 ];
>      platforms = platforms.linux ++ platforms.darwin;

```suggestion
```
