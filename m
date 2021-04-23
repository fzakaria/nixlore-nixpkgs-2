From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/unifi-video module and supporting packages
Date: Fri, 23 Apr 2021 05:01:10 +0000
Message-ID: <120297.rc618938749@nixpkgs.nixlore.dev>
In-Reply-To: <120297.patch.7659fca548e3@nixpkgs.nixlore.dev>
References: <120297@nixpkgs.nixlore.dev> <120297.patch.7659fca548e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120297#discussion_r618938749
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/java/commons/daemon/default.nix b/pkgs/development/libraries/java/commons/daemon/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  installPhase = ''
> +    tar xf ${src}
> +    mkdir -p $out/share/java
> +    cp *.jar $out/share/java/
> +  '';
> +
> +  meta = {
> +    homepage    = "http://commons.apache.org/proper/commons-daemon";

```suggestion
    homepage    = "https://commons.apache.org/proper/commons-daemon";
```
