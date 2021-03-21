From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-org: init at 1.4.0
Date: Sun, 21 Mar 2021 05:45:58 +0000
Message-ID: <117100.rc598225460@nixpkgs.nixlore.dev>
In-Reply-To: <117100.patch.e468ecbf8a01@nixpkgs.nixlore.dev>
References: <117100@nixpkgs.nixlore.dev> <117100.patch.e468ecbf8a01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117100#discussion_r598225460
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/go-org/default.nix b/pkgs/applications/misc/go-org/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  postInstallCheck = ''
> +    $out/bin/go-org > /dev/null
> +  '';
> +
> +  meta = with lib; {
> +    description = "Org-mode parser and static site generator in go";
> +    homepage = "https://niklasfasching..github.io/go-org";

```suggestion
    homepage = "https://niklasfasching.github.io/go-org";
```
