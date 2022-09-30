From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-careful: init at master
Date: Fri, 30 Sep 2022 05:05:37 +0000
Message-ID: <193542.rc984210279@nixpkgs.nixlore.dev>
In-Reply-To: <193542.patch.2bc3a0a632a2@nixpkgs.nixlore.dev>
References: <193542@nixpkgs.nixlore.dev> <193542.patch.2bc3a0a632a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193542#discussion_r984210279
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-careful/default.nix b/pkgs/development/tools/rust/cargo-careful/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  cargoSha256 = "sha256-g5IP7gm4o4do4ADs8N+airTtvofd5lnLyzWgrB6+zV0=";
> +
> +  meta = with lib; {
> +    description = "A cargo undefined behaviour checker";
> +    homepage = "https://github.com/RalfJung/cargo-careful";
> +    license = with licenses; [ mit asl20 ];

```suggestion
    license = with licenses; [  mit /* or */ asl20  ];
```
