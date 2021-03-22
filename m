From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaycwd: init at 0.0.1
Date: Mon, 22 Mar 2021 19:57:57 +0000
Message-ID: <117176.rc599032955@nixpkgs.nixlore.dev>
In-Reply-To: <117176.patch.ed94d899672e@nixpkgs.nixlore.dev>
References: <117176@nixpkgs.nixlore.dev> <117176.patch.ed94d899672e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117176#discussion_r599032955
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/swaycwd/default.nix b/pkgs/tools/wayland/swaycwd/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +      owner = "cab404";
> +      repo = "swaycwd";
> +      rev = "aca81695ec2102b9bca6f5bae364f69a8b9d399f";
> +      hash = "sha256-MkyY3wWByQo0l0J28xKDfGtxfazVPRyZHCObl9Fszh4=";
> +    };
> +
> +    configurePhase = ''
> +        {

```suggestion
        runHook preConfigure
        {
```
