From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scikit-learn: 0.24.1 -> 0.24.2
Date: Sat, 11 Sep 2021 13:53:19 +0000
Message-ID: <137267.rc706616028@nixpkgs.nixlore.dev>
In-Reply-To: <137267.patch.7cab2fe5eb8f@nixpkgs.nixlore.dev>
References: <137267@nixpkgs.nixlore.dev> <137267.patch.7cab2fe5eb8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137267#discussion_r706616028
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-learn/default.nix b/pkgs/development/python-modules/scikit-learn/default.nix
> @@ -19,23 +19,14 @@
> [...]
> -    sha256 = "oDNKGALmTWVgIsO/q1anP71r9LEpg0PzaIryFRgQu98=";
> +    sha256 = "0UcBoSQXkwOSzTiY6WRs9WcMGQuTNiXr51EbH317hzY=";
>    };
>  
> -  patches = [
> -    # This patch fixes compatibility with numpy 1.20. It was merged before 0.24.1 was released,
> -    # but for some reason was not included in the 0.24.1 release tarball.
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
