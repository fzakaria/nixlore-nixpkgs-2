From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kbst: init at 0.1.5
Date: Sun, 05 Dec 2021 23:34:59 +0000
Message-ID: <148764.rc762633378@nixpkgs.nixlore.dev>
In-Reply-To: <148764.patch.839f7a1e9c94@nixpkgs.nixlore.dev>
References: <148764@nixpkgs.nixlore.dev> <148764.patch.839f7a1e9c94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148764#discussion_r762633378
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kbst/default.nix b/pkgs/applications/networking/cluster/kbst/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  ldflags =
> +    let package_url = "github.com/kbst/kbst"; in
> +    [
> +      "-s" "-w"
> +      "-X ${package_url}.version=${version}"
> +      "-X ${package_url}.buildDate=unknown"
> +      "-X ${package_url}.gitCommit=${commit}"
> +      "-X ${package_url}.gitTag=${tag}"

```suggestion
      "-X ${package_url}.gitTag=v${version}"
```
