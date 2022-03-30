From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ntfy-sh: init at 1.18.1
Date: Wed, 30 Mar 2022 00:12:24 +0000
Message-ID: <166102.rc838005738@nixpkgs.nixlore.dev>
In-Reply-To: <166102.patch.cef54b1248c5@nixpkgs.nixlore.dev>
References: <166102@nixpkgs.nixlore.dev> <166102.patch.cef54b1248c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166102#discussion_r838005738
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ntfysh/default.nix b/pkgs/tools/misc/ntfysh/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    make server-deps-static-sites
> +  '';
> +
> +  meta = with lib; {
> +    description = "Send push notifications to your phone or desktop via PUT/POST";
> +    homepage = "https://ntfy.sh";
> +    license = licenses.asl20;
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
```
default for buildGoModule
