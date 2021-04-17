From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Sat, 17 Apr 2021 17:24:52 +0000
Message-ID: <119719.rc615280503@nixpkgs.nixlore.dev>
In-Reply-To: <119719@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r615280503
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/seafile/libevhtp.nix b/pkgs/servers/seafile/libevhtp.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  # postInstall = ''
> +  #   cp -r $src/oniguruma/* $out/include/
> +  # '';
> +
> +  meta = {
> +    description =
> +      "Create extremely-fast and secure embedded HTTP servers with ease.";

```suggestion
    description = "Create extremely-fast and secure embedded HTTP servers with ease.";
```
