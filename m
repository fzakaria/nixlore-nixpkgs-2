From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] got: init at 0.60
Date: Thu, 30 Sep 2021 15:22:43 +0000
Message-ID: <139453.rc719517370@nixpkgs.nixlore.dev>
In-Reply-To: <139453.patch.4acc1749db2c@nixpkgs.nixlore.dev>
References: <139453@nixpkgs.nixlore.dev> <139453.patch.4acc1749db2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139453#discussion_r719517370
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/got/default.nix b/pkgs/applications/version-management/got/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  installCheckPhase = ''
> +    test "$(./got/got --version)" = '${pname} "${version}"'
> +  '';
> +
> +  meta = with lib; {
> +    description =
> +      "A version control system which prioritizes ease of use and simplicity over flexibility";

```suggestion
    description = "A version control system which prioritizes ease of use and simplicity over flexibility";
```
