From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] synology-drive: init at 3.0.1-12674
Date: Tue, 16 Nov 2021 12:42:17 +0000
Message-ID: <141977.rc750232340@nixpkgs.nixlore.dev>
In-Reply-To: <141977.patch.fbe969c6c246@nixpkgs.nixlore.dev>
References: <141977@nixpkgs.nixlore.dev> <141977.patch.fbe969c6c246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141977#discussion_r750232340
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/synology-drive/default.nix b/pkgs/applications/networking/synology-drive/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +qt5.mkDerivation rec {
> +  pname = "synology-drive";
> +  subVersion = "12674";
> +  version = "3.0.1-${subVersion}";
> +
> +  src = fetchurl {
> +    url =
> +      "https://global.download.synology.com/download/Utility/SynologyDriveClient/${version}/Ubuntu/Installer/x86_64/synology-drive-client-${subVersion}.x86_64.deb";

```suggestion
    url = "https://global.download.synology.com/download/Utility/SynologyDriveClient/${version}/Ubuntu/Installer/x86_64/synology-drive-client-${subVersion}.x86_64.deb";
```
