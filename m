From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Synology Drive Client: init at 2.0.4
Date: Tue, 18 May 2021 11:02:12 +0000
Message-ID: <123493.rc634272120@nixpkgs.nixlore.dev>
In-Reply-To: <123493.patch.d96cbea14554@nixpkgs.nixlore.dev>
References: <123493@nixpkgs.nixlore.dev> <123493.patch.d96cbea14554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123493#discussion_r634272120
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/synology-drive-client/default.nix b/pkgs/applications/networking/synology-drive-client/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    rm -rf $out/opt/Synology/SynologyDrive/package/cloudstation/icon-overlay
> +    cp -r $out/usr/bin $out/bin
> +  '';
> +
> +  dontWrapQtApps = true;
> +
> +  meta = with stdenv.lib; {
> +    description = "synology drive client";

Should be a bit more descriptive rather than restating the name of the package [(see here)](https://nixos.org/manual/nixpkgs/stable/#sec-standard-meta-attributes)
