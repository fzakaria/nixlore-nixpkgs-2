From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nice-dcv-client: init at 2020.2.1737-1
Date: Sun, 06 Dec 2020 21:58:30 +0000
Message-ID: <103939.rc537132704@nixpkgs.nixlore.dev>
In-Reply-To: <103939.patch.7e8e71f73e37@nixpkgs.nixlore.dev>
References: <103939@nixpkgs.nixlore.dev> <103939.patch.7e8e71f73e37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103939#discussion_r537132704
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/nice-dcv-client/default.nix b/pkgs/applications/networking/remote/nice-dcv-client/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    sed -i "s#basedir=/usr#basedir=$out/usr#" $out/bin/dcvviewer
> +    ln -s $out/usr/share $out/share
> +    ${glib.dev}/bin/glib-compile-schemas $out/share/glib-2.0/schemas
> +    patchShebangs $out
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "NICE DCV is a high-performance remote display protocol";

```suggestion
    description = "High-performance remote display protocol";
```
