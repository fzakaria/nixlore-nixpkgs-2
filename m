From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fits-cloudctl: init at 0.9.11
Date: Thu, 26 Aug 2021 14:59:11 +0000
Message-ID: <135795.rc696715876@nixpkgs.nixlore.dev>
In-Reply-To: <135795.patch.6973cdef9530@nixpkgs.nixlore.dev>
References: <135795@nixpkgs.nixlore.dev> <135795.patch.6973cdef9530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135795#discussion_r696715876
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/fits-cloudctl/default.nix b/pkgs/tools/admin/fits-cloudctl/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  vendorSha256 = "1fs1jqxz36i25vyb0mznkjglz8wwq9a8884052cjpacvsgd3glkf";
> +
> +  meta = with lib; {
> +    description = "Command-line client for FI-TS Finance Cloud Native services";
> +    homepage = "https://github.com/fi-ts/cloudctl";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ j0xaf ];
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
```

default set by buildGoModule
