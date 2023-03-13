From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pysimdjson: 5.0.2
Date: Mon, 13 Mar 2023 10:08:19 +0000
Message-ID: <212882.rc1133699055@nixpkgs.nixlore.dev>
In-Reply-To: <212882.patch.a9bac44f96e9@nixpkgs.nixlore.dev>
References: <212882@nixpkgs.nixlore.dev> <212882.patch.a9bac44f96e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212882#discussion_r1133699055
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysimdjson/default.nix b/pkgs/development/python-modules/pysimdjson/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  ];
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "pysimdjson";
> +    homepage = "https://pysimdjson.tkte.ch/";
> +    maintainers = with maintainers; [samrose];

```suggestion
    maintainers = with maintainers; [ samrose ];
```
