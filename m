From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/multipath: add module for multipath-tools package
Date: Mon, 04 Oct 2021 14:40:47 +0000
Message-ID: <139833.rc721432807@nixpkgs.nixlore.dev>
In-Reply-To: <139833.patch.121cfd1998e5@nixpkgs.nixlore.dev>
References: <139833@nixpkgs.nixlore.dev> <139833.patch.121cfd1998e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139833#discussion_r721432807
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/multipath.nix b/nixos/modules/services/networking/multipath.nix
> @@ -0,0 +1,575 @@
> [...]
> +      default = [ ];
> +      example = literalExample ''
> +        [
> +          {
> +            vendor = "COMPELNT";
> +            product = "Compellent Vol";
> +            path_checker = tur;
> +            no_path_retry = queue;

```suggestion
            path_checker = "tur";
            no_path_retry = "queue";
```
