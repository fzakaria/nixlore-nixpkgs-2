From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphql-client: init at 0.10.0
Date: Mon, 25 Oct 2021 16:22:43 +0000
Message-ID: <142866.rc735763975@nixpkgs.nixlore.dev>
In-Reply-To: <142866.patch.1a83d487b75d@nixpkgs.nixlore.dev>
References: <142866@nixpkgs.nixlore.dev> <142866.patch.1a83d487b75d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142866#discussion_r735763975
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/graphql-client/default.nix b/pkgs/development/tools/graphql-client/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  buildInputs = [
> +    openssl
> +  ];
> +
> +  meta = with lib; {
> +    description = "A GraphQL tool for Rust projects";
> +    homepage = "https://github.com/graphql-rust/graphql-client";
> +    license = with licenses; [ asl20 ];

```suggestion
    license = with licenses; [ asl20 /* or */ mit ];
```
