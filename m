From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway-launcher-desktop: init at 1.5.4
Date: Thu, 10 Mar 2022 12:35:25 +0000
Message-ID: <163182.rc823672165@nixpkgs.nixlore.dev>
In-Reply-To: <163182.patch.fb4fe342b82b@nixpkgs.nixlore.dev>
References: <163182@nixpkgs.nixlore.dev> <163182.patch.fb4fe342b82b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163182#discussion_r823672165
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sway-launcher-desktop/default.nix b/pkgs/applications/misc/sway-launcher-desktop/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Biont";
> +    repo = "sway-launcher-desktop";
> +    rev = "a40da16223698f44f66a5184b28d74ecae3326be";
> +    sha256 = "sha256-Fm+R5Wkwgvu2hBLzySVz6k6fjF8tpJ5dY5Hiow+Qa8c=";
> +  };
> +
> +  patchPhase = ''

```suggestion
  postPatch = ''
```
