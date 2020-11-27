From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] megapixels: init at 0.14.0
Date: Fri, 27 Nov 2020 09:21:51 +0000
Message-ID: <98479.rc531476315@nixpkgs.nixlore.dev>
In-Reply-To: <98479.patch.1ae6b4c2ee29@nixpkgs.nixlore.dev>
References: <98479@nixpkgs.nixlore.dev> <98479.patch.1ae6b4c2ee29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98479#discussion_r531476315
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/megapixels/default.nix b/pkgs/applications/graphics/megapixels/default.nix
> @@ -0,0 +1,45 @@
> +{ stdenv
> +, lib

```suggestion
{ stdenv
```

Please only use stdenv or lib.
