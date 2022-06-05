From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expressvpn: init at 3.25.0.13
Date: Sun, 05 Jun 2022 17:16:10 +0000
Message-ID: <175140.rc889714762@nixpkgs.nixlore.dev>
In-Reply-To: <175140.patch.feff6ddbe7b9@nixpkgs.nixlore.dev>
References: <175140@nixpkgs.nixlore.dev> <175140.patch.feff6ddbe7b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175140#discussion_r889714762
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/expressvpn/default.nix b/pkgs/applications/networking/expressvpn/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +, stdenvNoCC
> +, sysctl
> +, writeScript
> +}:
> +
> +let
> +  name = "expressvpn";
> +  version = "3.24.0.2-1";

```suggestion
  version = "3.24.0.2";
```
thats the real version number. -1 is something that the deb generators append.
