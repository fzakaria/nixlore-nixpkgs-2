From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemmy-help: init at 0.9.0
Date: Fri, 04 Nov 2022 02:20:03 +0000
Message-ID: <199418.rc1013544958@nixpkgs.nixlore.dev>
In-Reply-To: <199418.patch.2b74718fdc7f@nixpkgs.nixlore.dev>
References: <199418@nixpkgs.nixlore.dev> <199418.patch.2b74718fdc7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199418#discussion_r1013544958
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lemmy-help/default.nix b/pkgs/tools/misc/lemmy-help/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "numToStr";
> +    repo = "lemmy-help";
> +    rev = "v${version}";
> +    sha256 = "sha256-VY8sGxS8wwrezTe4ht9xdr4iE2n9fNSNhfCeGDJL5Lo=";
> +  };
> +
> +  buildNoDefaultFeatures = true;

there doesn't seem to be default features?
