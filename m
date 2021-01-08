From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libplacebo: use upstreamed patch
Date: Fri, 08 Jan 2021 08:29:10 +0000
Message-ID: <108730.rc553805165@nixpkgs.nixlore.dev>
In-Reply-To: <108730.patch.95b754cf4228@nixpkgs.nixlore.dev>
References: <108730@nixpkgs.nixlore.dev> <108730.patch.95b754cf4228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108730#discussion_r553805165
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libplacebo/default.nix b/pkgs/development/libraries/libplacebo/default.nix
> @@ -18,7 +18,11 @@ stdenv.mkDerivation rec {
>    version = "2.72.2";
>  
>    patches = [
> -    ./glsl-import.patch
> +    (fetchpatch {
> +      # Upstream MR: https://code.videolan.org/videolan/libplacebo/-/merge_requests/131

```suggestion
      # support glslang>=11.0.0; Upstream MR: https://code.videolan.org/videolan/libplacebo/-/merge_requests/131
```
