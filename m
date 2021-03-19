From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eddie-ui: init at 2.20.0
Date: Fri, 19 Mar 2021 18:58:19 +0000
Message-ID: <105195.rc597910712@nixpkgs.nixlore.dev>
In-Reply-To: <105195.rc531825730@nixpkgs.nixlore.dev>
References: <105195@nixpkgs.nixlore.dev> <105195.rc531825730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105195#discussion_r597910712
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/eddie-ui/default.nix b/pkgs/applications/networking/eddie-ui/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +    else "x64";
> +  src = fetchFromGitHub {
> +    owner = "AirVPN";
> +    repo = "Eddie";
> +    rev = "2.18.9";
> +    sha256 = "1nvnvy6lskydfrlsrbyk065hl6zxdyivhrynydny1kirz3qmrw61";
> +  };
> +  sourceRoot= "/build/source/src/UI.GTK.Linux.Tray";

```suggestion
  sourceRoot= "src/UI.GTK.Linux.Tray";
```

This should be relative and not absolute.
