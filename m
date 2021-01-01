From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.pillow: Add libxcb support, convert to generic; pythonPackages.pillow-simd: Init at 7.0.0.post3
Date: Fri, 01 Jan 2021 05:02:10 +0000
Message-ID: <108098.rc550731583@nixpkgs.nixlore.dev>
In-Reply-To: <108098.rc550731458@nixpkgs.nixlore.dev>
References: <108098@nixpkgs.nixlore.dev> <108098.rc550731458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108098#discussion_r550731583
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pillow-simd/default.nix b/pkgs/development/python-modules/pillow-simd/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +  pname = "Pillow-SIMD";
> +  version = "7.0.0.post3";
> +
> +  src = fetchFromGitHub {
> +    owner = "uploadcare";
> +    repo = "pillow-simd";
> +    # there are no upstream tags. Grab the commit when the version in src/PIL/_version.py is bumped
> +    rev = "485d2fe0779a6b0fbda7d149e2ee2a3e6bf168f3";

You are right. I was confused by the upstream tags.
