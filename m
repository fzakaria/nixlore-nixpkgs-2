From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] semantik: Init at 1.2.5
Date: Sun, 21 Mar 2021 16:47:54 +0000
Message-ID: <95818.rc598306659@nixpkgs.nixlore.dev>
In-Reply-To: <95818.patch.0676f719510b@nixpkgs.nixlore.dev>
References: <95818@nixpkgs.nixlore.dev> <95818.patch.0676f719510b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95818#discussion_r598306659
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/semantik/default.nix b/pkgs/applications/office/semantik/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +      --replace @Qt5WebEngine@ "${qtwebengine}" \
> +      --replace @Qt5WebEngine_dev@ "${lib.getDev qtwebengine}" \
> +      --replace /usr/include/KF5/KDELibs4Support "${lib.getDev kdelibs4support}/include/KF5/KDELibs4Support"
> +  '';
> +
> +  nativeBuildInputs = [ (lib.getDev qtsvg) (lib.getLib qtsvg) python3 pkg-config wafHook cmake ];
> +
> +  buildInputs = [

```suggestion
  buildInputs = [
```
