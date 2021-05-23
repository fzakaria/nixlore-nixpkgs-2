From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Synology Drive Client: init at 2.0.4
Date: Sun, 23 May 2021 16:48:33 +0000
Message-ID: <123493.rc637572959@nixpkgs.nixlore.dev>
In-Reply-To: <123493.patch.d96cbea14554@nixpkgs.nixlore.dev>
References: <123493@nixpkgs.nixlore.dev> <123493.patch.d96cbea14554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123493#discussion_r637572959
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/synology-drive-client/default.nix b/pkgs/applications/networking/synology-drive-client/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +    rm -rf $out/opt/Synology/SynologyDrive/package/cloudstation/icon-overlay
> +    cp -r $out/usr/bin $out/bin
> +  '';
> +
> +  dontWrapQtApps = true;
> +
> +  meta = with lib; {
> +    description = "Desktop application to synchronize files and folders between the computer and the Synology Drive server to access, browse, and share files via file browser";

```suggestion
    description = "Desktop application to synchronize files and folders between the computer and the Synology Drive server";
```

otherwise it is a bit long. Maybe add the full to longDescription.
