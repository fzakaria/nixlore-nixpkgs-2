From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Osmscout server
Date: Mon, 22 Feb 2021 01:11:06 +0000
Message-ID: <108354.rc579899750@nixpkgs.nixlore.dev>
In-Reply-To: <108354.patch.4198e629872f@nixpkgs.nixlore.dev>
References: <108354@nixpkgs.nixlore.dev> <108354.patch.4198e629872f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108354#discussion_r579899750
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/osmscout-server/default.nix b/pkgs/applications/misc/osmscout-server/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "rinigus";
> +    repo = "osmscout-server";
> +    rev = version;
> +    sha256 = "0rpsi6nyhcz6bv0jab4vixkxhjmn84xi0q2xz15a097hn46cklx9";
> +    fetchSubmodules = true;
> +  };
> +  patches = [ ./0001-Fix-MHD_-function-signatures-for-stricter-compilers.patch ];

Can you submit this patch to upstream?

```suggestion

  patches = [ ./0001-Fix-MHD_-function-signatures-for-stricter-compilers.patch ];
```
