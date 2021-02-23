From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: init at 3.1.3.925
Date: Tue, 23 Feb 2021 23:04:31 +0000
Message-ID: <114162.rc581453862@nixpkgs.nixlore.dev>
In-Reply-To: <114162.patch.128a37174f80@nixpkgs.nixlore.dev>
References: <114162@nixpkgs.nixlore.dev> <114162.patch.128a37174f80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114162#discussion_r581453862
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/aws-workspaces/default.nix b/pkgs/applications/networking/remote/aws-workspaces/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    wrapProgram $out/bin/workspacesclient \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath buildInputs}" \
> +      --set GDK_PIXBUF_MODULE_FILE "${librsvg.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache" \
> +      --set GIO_EXTRA_MODULES "${glib-networking.out}/lib/gio/modules"
> +  '';
> +
> +  meta = with lib; {
> +    description = "Client for Amazon WorkSpaces, a managed, secure Desktop-as-a-Service (DaaS) solution.";

```suggestion
    description = "Client for Amazon WorkSpaces, a managed, secure Desktop-as-a-Service (DaaS) solution";
```
