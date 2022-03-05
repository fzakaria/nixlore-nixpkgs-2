From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tubular: init at 2022.2.1
Date: Sat, 05 Mar 2022 22:43:22 +0000
Message-ID: <161538.rc820155328@nixpkgs.nixlore.dev>
In-Reply-To: <161538.patch.19ee5768a67d@nixpkgs.nixlore.dev>
References: <161538@nixpkgs.nixlore.dev> <161538.patch.19ee5768a67d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161538#discussion_r820155328
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tubular/default.nix b/pkgs/tools/networking/tubular/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  # check fails
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "BSD socket API on steroids";
> +    homepage = "https://github.com/cloudflare/tubular";
> +    license = licenses.bsd3;
> +    platforms = platforms.linux;

Can it not be built on other platforms?
```suggestion
    platforms = platforms.all;
```
