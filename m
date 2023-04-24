From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] loupe: init at unstable-2023-03-14
Date: Mon, 24 Apr 2023 22:50:44 +0000
Message-ID: <202692.rc1175846013@nixpkgs.nixlore.dev>
In-Reply-To: <202692.patch.47cbfbb6d761@nixpkgs.nixlore.dev>
References: <202692@nixpkgs.nixlore.dev> <202692.patch.47cbfbb6d761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202692#discussion_r1175846013
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/loupe/default.nix b/pkgs/applications/graphics/loupe/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +, shared-mime-info
> +, libheif
> +, libxml2
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "loupe";
> +  version = "unstable-2023-03-14";

```suggestion
  version = "44.0";
```
