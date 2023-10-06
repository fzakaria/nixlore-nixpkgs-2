From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.protoc-gen-ts: init at 2.9.1
Date: Fri, 06 Oct 2023 23:58:09 +0000
Message-ID: <256170.rc1349398382@nixpkgs.nixlore.dev>
In-Reply-To: <256170@nixpkgs.nixlore.dev>
References: <256170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256170#discussion_r1349398382
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
> @@ -274,6 +274,9 @@ final: prev: {
>      };
>    };
>  
> +  protoc-gen-ts =
> +    final."@protobuf-ts/plugin".override { name = "protoc-gen-ts"; };

style nit (for consistency with the rest of the file):

```suggestion
  protoc-gen-ts = final."@protobuf-ts/plugin".override {
    name = "protoc-gen-ts";
  };
```
