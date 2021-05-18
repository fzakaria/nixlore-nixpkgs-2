From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Synology Drive Client: init at 2.0.4
Date: Tue, 18 May 2021 11:03:47 +0000
Message-ID: <123493.rc634273105@nixpkgs.nixlore.dev>
In-Reply-To: <123493.patch.d96cbea14554@nixpkgs.nixlore.dev>
References: <123493@nixpkgs.nixlore.dev> <123493.patch.d96cbea14554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123493#discussion_r634273105
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/synology-drive-client/default.nix b/pkgs/applications/networking/synology-drive-client/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +  srcs = [
> +    (fetchurl {
> +      url = "http://archive.ubuntu.com/ubuntu/pool/universe/q/qtlocation-opensource-src/libqt5positioning5_5.15.2+dfsg-2_amd64.deb";
> +      sha256 = "01f9qgqkd6m3idr5f0w2k5cl9sjk7617fzp023d0qfnsw661wy56";
> +    })
> +    (fetchurl {
> +      url = "https://global.download.synology.com/download/Utility/SynologyDriveClient/2.0.4-11112/Ubuntu/Installer/x86_64/synology-drive-client-11112.x86_64.deb";

It would be nice if this url was based on the version rather than hardcoded
