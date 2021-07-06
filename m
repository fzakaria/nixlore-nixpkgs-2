From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.xattr: init at 61.60.1
Date: Tue, 06 Jul 2021 00:06:00 +0000
Message-ID: <126079.rc664161061@nixpkgs.nixlore.dev>
In-Reply-To: <126079.patch.8ec25ac58240@nixpkgs.nixlore.dev>
References: <126079@nixpkgs.nixlore.dev> <126079.patch.8ec25ac58240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126079#discussion_r664161061
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/xattr/default.nix b/pkgs/os-specific/darwin/xattr/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +, unifdef
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "xattr";
> +  version = "61.60.1";
> +
> +  src = fetchzip rec {

```suggestion
  src = fetchzip {
```
