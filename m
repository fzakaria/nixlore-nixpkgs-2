From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libjxl: init at 2021-06-22-409efe02 (jpeg-xl reference implementation)
Date: Sun, 08 Nov 2020 22:15:27 +0000
Message-ID: <103160.rc519484706@nixpkgs.nixlore.dev>
In-Reply-To: <103160@nixpkgs.nixlore.dev>
References: <103160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103160#discussion_r519484706
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jpeg-xl/default.nix b/pkgs/development/libraries/jpeg-xl/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  doInstallCheck = true;
> +  installCheckTarget = "test";
> +
> +  meta = with lib; {
> +    homepage = http://libjpeg-turbo.virtualgl.org/;
> +    description = "JPEG XL image format reference implementation.";
> +    license = licenses.asl20;
> +    maintainers = [ maintainers.nh2 ];

```suggestion
    maintainers = with maintainers; [ nh2 ];
```
