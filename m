From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] millipixels: init at 0.22.0
Date: Tue, 25 Jul 2023 20:07:13 +0000
Message-ID: <241324.rc1274058337@nixpkgs.nixlore.dev>
In-Reply-To: <241324@nixpkgs.nixlore.dev>
References: <241324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241324#discussion_r1274058337
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/millipixels/default.nix b/pkgs/applications/graphics/millipixels/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/millipixels \
> +      --prefix PATH : ${lib.escapeShellArg runtimePath}
> +  '';
> +
> +  meta = with lib; {
> +    description = "A camera application for the Librem 5";

```suggestion
    description = "Camera application for the Librem 5";
```
