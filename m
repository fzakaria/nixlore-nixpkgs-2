From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pulumi: init at 3.25.1
Date: Mon, 28 Mar 2022 13:28:47 +0000
Message-ID: <163062.rc836430960@nixpkgs.nixlore.dev>
In-Reply-To: <163062.patch.3510fba9b0b7@nixpkgs.nixlore.dev>
References: <163062@nixpkgs.nixlore.dev> <163062.patch.3510fba9b0b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163062#discussion_r836430960
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pulumi-aws/default.nix b/pkgs/development/python-modules/pulumi-aws/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  # checks require cloud resources
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Pulumi python amazon web services provider";
> +    homepage = "https://github.com/pulumi/pulumi-aws";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ costrouc ];

```suggestion
    maintainers = with maintainers; [ teto ];
```
