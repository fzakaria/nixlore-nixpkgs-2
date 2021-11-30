From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hypnotix: init at 2.0
Date: Tue, 30 Nov 2021 19:07:30 +0000
Message-ID: <143241.rc759580644@nixpkgs.nixlore.dev>
In-Reply-To: <143241.patch.79c450b35320@nixpkgs.nixlore.dev>
References: <143241@nixpkgs.nixlore.dev> <143241.patch.79c450b35320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143241#discussion_r759580644
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/hypnotix/default.nix b/pkgs/applications/video/hypnotix/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    hicolor-icon-theme
> +    mpv
> +    python3
> +    python3Packages.wrapPython
> +    wrapGAppsHook
> +  ];
> +
> +  propagatedBuildInputs = with python3Packages; [

```suggestion
  propagatedBuildInputs = with python3.pkgs; [
```
