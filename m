From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vk-bootstrap: init at 0.5
Date: Sun, 07 Aug 2022 02:12:41 +0000
Message-ID: <184600.rc939596295@nixpkgs.nixlore.dev>
In-Reply-To: <184600.patch.14a7e7154b84@nixpkgs.nixlore.dev>
References: <184600@nixpkgs.nixlore.dev> <184600.patch.14a7e7154b84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184600#discussion_r939596295
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vk-bootstrap/default.nix b/pkgs/development/libraries/vk-bootstrap/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +, vulkan-headers
> +, glfw
> +, catch2
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "vk-bootstrap";
> +  version = "0.5";

```suggestion
  version = "0.5";
  outputs = [ "out" "dev" ];
```
