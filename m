From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-tour: refactor, add desktop entry, 0.0.1 -> unstable-2022-01-03
Date: Tue, 15 Mar 2022 16:17:15 +0000
Message-ID: <163575.rc827166220@nixpkgs.nixlore.dev>
In-Reply-To: <163575.patch.1b9bb6909a44@nixpkgs.nixlore.dev>
References: <163575@nixpkgs.nixlore.dev> <163575.patch.1b9bb6909a44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163575#discussion_r827166220
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nix-tour/default.nix b/pkgs/applications/misc/nix-tour/default.nix
> @@ -1,34 +1,46 @@
> [...]
>    buildInputs = [ electron ];
>  
> -  src = fetchgit {
> -    url = "https://github.com/nixcloud/tour_of_nix";
> -    rev = "v${version}";
> -    sha256 = "09b1vxli4zv1nhqnj6c0vrrl51gaira94i8l7ww96fixqxjgdwvb";
> -  };
> +  dontPatch = true;

```suggestion
```
Please don't disable things which don't break things. This is annoying when overriding.
