From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scli: init at 0.6.1
Date: Mon, 10 May 2021 22:44:15 +0000
Message-ID: <122315.rc629729636@nixpkgs.nixlore.dev>
In-Reply-To: <122315.patch.20bb6ae50695@nixpkgs.nixlore.dev>
References: <122315@nixpkgs.nixlore.dev> <122315.patch.20bb6ae50695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122315#discussion_r629729636
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/scli/default.nix b/pkgs/applications/misc/scli/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  '';
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    install -m755 -D scli $out/bin/scli
> +  '';
> +  meta = with lib; {
> +    name = "scli";
> +    description = "scli is a simple terminal user interface for Signal";

```suggestion
    description = "Simple terminal user interface for Signal";
```
