From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Skipper: init at 3.2.25.1701
Date: Tue, 24 Nov 2020 23:47:34 +0000
Message-ID: <99233.rc530017233@nixpkgs.nixlore.dev>
In-Reply-To: <99233.patch.fc34784b8dc3@nixpkgs.nixlore.dev>
References: <99233@nixpkgs.nixlore.dev> <99233.patch.fc34784b8dc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99233#discussion_r530017233
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/inventic/skipper.nix b/pkgs/applications/editors/inventic/skipper.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  postFixup = ''
> +    wrapQtApp $out/opt/Skipper
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description =
> +      "An ORM framework editor for Doctrine, Symfony, Laravel, etc.";

```suggestion
    description = "An ORM framework editor for Doctrine, Symfony, Laravel, etc.";
```
