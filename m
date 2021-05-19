From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman-compose: 0.1.5 -> 0.2.0pre-2021-05-18
Date: Wed, 19 May 2021 09:35:10 +0000
Message-ID: <123591.rc635073997@nixpkgs.nixlore.dev>
In-Reply-To: <123591.rc635053755@nixpkgs.nixlore.dev>
References: <123591@nixpkgs.nixlore.dev> <123591.rc635053755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123591#discussion_r635073997
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/podman-compose/default.nix b/pkgs/applications/virtualization/podman-compose/default.nix
> @@ -1,12 +1,19 @@
> [...]
> +  # As of May 2021, the latest release (0.1.5) has fewer than half of all
> +  # commits. This project seems to have no release management, so the last
> +  # commit is the best one until proven otherwise.
> +  src = fetchFromGitHub {
> +    repo = "podman-compose";
> +    owner = "containers";
> +    rev = "62d2024feecf312e9591cc145f49cee9c70ab4fe";
> +    sha256 = "sha256:17992imkvi6129wvajsp0iz5iicfmh53i20qy2mzz17kcz30r2pp";

I don't understand why you care about this, but it's done.
