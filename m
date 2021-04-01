From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotify-qt: init at v3.5
Date: Thu, 01 Apr 2021 16:07:40 +0000
Message-ID: <118261.rc605777116@nixpkgs.nixlore.dev>
In-Reply-To: <118261.patch.3a15e9609c9e@nixpkgs.nixlore.dev>
References: <118261@nixpkgs.nixlore.dev> <118261.patch.3a15e9609c9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118261#discussion_r605777116
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify-qt/default.nix b/pkgs/applications/audio/spotify-qt/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  libxcb,
> +  qtbase,
> +  qtsvg
> +}:
> +
> +mkDerivation rec {
> +   pname = "spotify-qt";
> +   version = "v3.5";

```suggestion
   version = "3.5";
```
