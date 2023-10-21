From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/soft-serve: init
Date: Sat, 21 Oct 2023 14:17:54 +0000
Message-ID: <242467.rc1367737072@nixpkgs.nixlore.dev>
In-Reply-To: <242467.patch.77f7b5a3e5cf@nixpkgs.nixlore.dev>
References: <242467@nixpkgs.nixlore.dev> <242467.patch.77f7b5a3e5cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242467#discussion_r1367737072
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/soft-serve.nix b/nixos/tests/soft-serve.nix
> @@ -0,0 +1,104 @@
> [...]
> +  statsPort = 8233;
> +  gitPort = 8418;
> +in
> +{
> +  name = "soft-serve";
> +  meta = with pkgs.lib.maintainers; {
> +    maintainers = [ dadada ];
> +  };

```suggestion
  meta.maintainers = with lib.maintainers; [ dadada ];
```
