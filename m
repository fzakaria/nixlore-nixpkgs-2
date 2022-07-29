From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flare-floss: 1.7.0 -> 2.0.0
Date: Fri, 29 Jul 2022 18:14:04 +0000
Message-ID: <182814.rc933512132@nixpkgs.nixlore.dev>
In-Reply-To: <182814.patch.ec0058d69ead@nixpkgs.nixlore.dev>
References: <182814@nixpkgs.nixlore.dev> <182814.patch.ec0058d69ead@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182814#discussion_r933512132
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/flare-floss/default.nix b/pkgs/tools/security/flare-floss/default.nix
> @@ -1,45 +1,110 @@
> [...]
> +    tqdm
> +  ] ++ viv-utils.optional-dependencies.flirt;
>  
> -  checkInputs = with python3.pkgs; [
> +  checkInputs = [
> +    pytest
> +    pytest-cov
> +    pytest-instafail

```suggestion
```
coverage is not interesting to us
