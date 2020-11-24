From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lbry: init at 0.48.2
Date: Tue, 24 Nov 2020 22:55:34 +0000
Message-ID: <96368.rc529970663@nixpkgs.nixlore.dev>
In-Reply-To: <96368.patch.83ad263f8092@nixpkgs.nixlore.dev>
References: <96368@nixpkgs.nixlore.dev> <96368.patch.83ad263f8092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96368#discussion_r529970663
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/lbry/default.nix b/pkgs/applications/video/lbry/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +      # Fix the desktop link
> +      substituteInPlace $out/share/applications/lbry.desktop \
> +        --replace /opt/LBRY/ $out/bin/
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    changelog = "https://github.com/lbryio/lbry-desktop/blob/v${version}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/lbryio/lbry-desktop/blob/master/CHANGELOG.md";
```
