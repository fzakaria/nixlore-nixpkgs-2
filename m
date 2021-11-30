From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hypnotix: init at 2.0
Date: Tue, 30 Nov 2021 19:08:29 +0000
Message-ID: <143241.rc759581316@nixpkgs.nixlore.dev>
In-Reply-To: <143241.patch.79c450b35320@nixpkgs.nixlore.dev>
References: <143241@nixpkgs.nixlore.dev> <143241.patch.79c450b35320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143241#discussion_r759581316
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/hypnotix/default.nix b/pkgs/applications/video/hypnotix/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +  version = "2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "linuxmint";
> +    repo = "hypnotix";
> +    rev = version;
> +    sha256 = "1silrdyi1i6dghcxs91vhqw76srmxjqbrqcyzsjmddsv8a0nzaim";
> +  };

```suggestion
  };

  nativeBuildInputs = [
    glib.dev # for glib-compile-schemas
  ];
```
