From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] docker-buildx: init at 0.5.1
Date: Wed, 20 Jan 2021 09:24:38 +0000
Message-ID: <107302.rc560807197@nixpkgs.nixlore.dev>
In-Reply-To: <107302.patch.e431ff7e2efc@nixpkgs.nixlore.dev>
References: <107302@nixpkgs.nixlore.dev> <107302.patch.e431ff7e2efc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107302#discussion_r560807197
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/buildx.nix b/pkgs/applications/virtualization/docker/buildx.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  vendorSha256 = null;
> +
> +  installPhase = ''
> +    install -D $GOPATH/bin/buildx $out/libexec/docker/cli-plugins/docker-buildx
> +  '';
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
