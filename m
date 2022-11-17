From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-arango: init at 7.5.1
Date: Thu, 17 Nov 2022 00:55:36 +0000
Message-ID: <193783.rc1024651703@nixpkgs.nixlore.dev>
In-Reply-To: <193783.patch.09a033a6af2f@nixpkgs.nixlore.dev>
References: <193783@nixpkgs.nixlore.dev> <193783.patch.09a033a6af2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193783#discussion_r1024651703
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-arango/default.nix b/pkgs/development/python-modules/python-arango/default.nix
> @@ -0,0 +1,139 @@
> [...]
> +      --server.jwt-secret=${testDBOpts.secret} \
> +      --javascript.app-path=.nix-test/app \
> +      --log.file=.nix-test/log \
> +      --database.directory=.nix-test/data \
> +      --foxx.api=false &
> +  '';
> +
> +  pytestArgsArray = [

```suggestion
  pytestFlagsArray = [
```
