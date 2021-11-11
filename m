From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] synology-drive-client: init at 3.0.2
Date: Thu, 11 Nov 2021 13:41:06 +0000
Message-ID: <144706.rc747508043@nixpkgs.nixlore.dev>
In-Reply-To: <144706.patch.5a34c177d615@nixpkgs.nixlore.dev>
References: <144706@nixpkgs.nixlore.dev> <144706.patch.5a34c177d615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144706#discussion_r747508043
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/synology/drive.nix b/pkgs/applications/networking/synology/drive.nix
> @@ -0,0 +1,91 @@
> [...]
> +        --replace /opt/Synology/SynologyDrive $out/opt/Synology/SynologyDrive \
> +        --replace /opt/apps/com.synology.drive/files/Synology/SynologyDrive $out/opt/Synology/SynologyDrive
> +    '';
> +
> +    dontWrapQtApps = true;
> +
> +  };
> +  darwin = stdenv.mkDerivation {

```suggestion
    dontWrapQtApps = true;
  };

  darwin = stdenv.mkDerivation {
```
