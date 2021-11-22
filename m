From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-go-vtproto: init at 0.2.0
Date: Mon, 22 Nov 2021 15:36:20 +0000
Message-ID: <144449.rc754394479@nixpkgs.nixlore.dev>
In-Reply-To: <144449.patch.aefd67192ea8@nixpkgs.nixlore.dev>
References: <144449@nixpkgs.nixlore.dev> <144449.patch.aefd67192ea8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144449#discussion_r754394479
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/protoc-gen-go-vtproto/default.nix b/pkgs/development/tools/protoc-gen-go-vtproto/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +}:
> +let
> +  version = "0.2.0";
> +in
> +buildGoModule {
> +  inherit version;
> +
> +  pname = "protoc-gen-go-vtproto";

```suggestion
}:

buildGoModule rec {
  pname = "protoc-gen-go-vtproto";
  version = "0.2.0";
```
