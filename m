From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Wed, 13 Sep 2023 03:43:19 +0000
Message-ID: <224881.rc1323894049@nixpkgs.nixlore.dev>
In-Reply-To: <224881@nixpkgs.nixlore.dev>
References: <224881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224881#discussion_r1323894049
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pihole/default.nix b/pkgs/tools/networking/pihole/default.nix
> @@ -0,0 +1,256 @@
> [...]
> +  pname = "pihole";
> +  version = "5.17.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "pi-hole";
> +    repo = "pi-hole";
> +    rev = "v${version}";
> +    sha256 = "sha256-r0aWnFPfYeVP4KU/Usf9TjxFOvdHO23sVVO/MFfbtms=";

```suggestion
    hash = "sha256-r0aWnFPfYeVP4KU/Usf9TjxFOvdHO23sVVO/MFfbtms=";
```
