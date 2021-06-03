From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hp2p: init at 3.3
Date: Thu, 03 Jun 2021 10:03:38 +0000
Message-ID: <96998.rc644661998@nixpkgs.nixlore.dev>
In-Reply-To: <96998.patch.a4127fa9430d@nixpkgs.nixlore.dev>
References: <96998@nixpkgs.nixlore.dev> <96998.patch.a4127fa9430d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96998#discussion_r644661998
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/hp2p/default.nix b/pkgs/tools/networking/hp2p/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    export CXX=mpic++
> +  '';
> +
> +  postInstall = ''
> +    wrapPythonPrograms
> +  '';
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
