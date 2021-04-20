From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manix: 0.6.2 -> 0.6.3
Date: Tue, 20 Apr 2021 16:44:42 +0000
Message-ID: <119912.rc616863081@nixpkgs.nixlore.dev>
In-Reply-To: <119912.patch.5bad8a14c75d@nixpkgs.nixlore.dev>
References: <119912@nixpkgs.nixlore.dev> <119912.patch.5bad8a14c75d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119912#discussion_r616863081
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/manix/default.nix b/pkgs/tools/nix/manix/default.nix
> @@ -2,18 +2,18 @@
> [...]
>      owner = "mlvzk";
>      repo  = pname;
>      rev = "v${version}";
> -    sha256 = "0fv3sgzwjsgq2h1177r8r1cl5zrfja4ll801sd0bzj3nzmkyww7p";
> +    sha256 = "1b7xi8c2drbwzfz70czddc4j33s7g1alirv12dwl91hbqxifx8qs";
>    };
>  
>    buildInputs = lib.optional stdenv.isDarwin [ darwin.Security ];

```suggestion
  buildInputs = lib.optional stdenv.isDarwin [ Security ];
```

and please put Security in inputs and inherit like in https://github.com/NixOS/nixpkgs/blob/2b34c2c17aea16342cc520316e80a835381cc200/pkgs/top-level/all-packages.nix#L4743
