From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jacktrip: init at 1.5.3
Date: Wed, 30 Mar 2022 01:00:41 +0000
Message-ID: <166137.rc838023402@nixpkgs.nixlore.dev>
In-Reply-To: <166137.patch.04b562a53a9e@nixpkgs.nixlore.dev>
References: <166137@nixpkgs.nixlore.dev> <166137.patch.04b562a53a9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166137#discussion_r838023402
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/jacktrip/default.nix b/pkgs/applications/audio/jacktrip/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "jacktrip";
> +    repo = "jacktrip";
> +    rev = "v${version}";
> +    sha256 = "sha256-sfAYMTnBjT4LkgksyzDGGy97NLX5ljjhNDFioQnTzLs=";
> +  };
> +
> +  preConfigure = ''rm build'';

```suggestion
  preConfigure = ''
    rm build
  '';
```
