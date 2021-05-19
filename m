From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bunyan-rs: init at 0.1.2
Date: Wed, 19 May 2021 15:54:05 +0000
Message-ID: <123684.rc635376246@nixpkgs.nixlore.dev>
In-Reply-To: <123684.patch.119a3e6a351d@nixpkgs.nixlore.dev>
References: <123684@nixpkgs.nixlore.dev> <123684.patch.119a3e6a351d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123684#discussion_r635376246
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/bunyan-rs/default.nix b/pkgs/development/tools/bunyan-rs/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  };
> +
> +  cargoSha256 = "sha256-UZAiXLbRhr2J7QFf7x+JbEjc6p2AoVHYMgyARuwaB7E=";
> +
> +  meta = with lib; {
> +    description = "A CLI to pretty print logs in bunyan format (Rust port of the original JavaScript bunyan CLI)";
> +    homepage = "https://github.com/LukeMathWalker/bunyan";
> +    license = licenses.mit;

```suggestion
    license = with licenses; [ asl20 mit ];
```
Bottom of the readme says that it's dual licensed under both the apache 2.0 license and mit
