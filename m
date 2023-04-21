From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] birdwatcher: init at 2.2.4, alice-lg: init at 6.0.0, nixos/birdwatcher: init, nixos/alice-lg: init
Date: Fri, 21 Apr 2023 11:26:32 +0000
Message-ID: <226830.rc1173659033@nixpkgs.nixlore.dev>
In-Reply-To: <226830.patch.c2690b654483@nixpkgs.nixlore.dev>
References: <226830@nixpkgs.nixlore.dev> <226830.patch.c2690b654483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226830#discussion_r1173659033
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/alice-lg/default.nix b/pkgs/servers/alice-lg/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  '';
> +
> +  subPackages = [ "cmd/alice-lg" ];
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/alice-lg/alice-lg";
> +    description = "A looking-glass for bpg sessions";

```suggestion
    description = "A looking-glass for BGP sessions";
```
