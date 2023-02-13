From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] multipass: init at 1.11.0
Date: Mon, 13 Feb 2023 02:10:57 +0000
Message-ID: <214193.rc1103934164@nixpkgs.nixlore.dev>
In-Reply-To: <214193.rc1097930541@nixpkgs.nixlore.dev>
References: <214193@nixpkgs.nixlore.dev> <214193.rc1097930541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214193#discussion_r1103934164
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/multipass/default.nix b/pkgs/tools/virtualization/multipass/default.nix
> @@ -0,0 +1,128 @@
> [...]
> +  inherit pname version;
> +
> +  src = fetchFromGitHub {
> +    owner = "canonical";
> +    repo = "multipass";
> +    rev = "refs/tags/v${version}";
> +    sha256 = "sha256-2d8piIIecoSI3BfOgAVlXl5P2UYDaNlxUgHXWbnSdkg=";
> +    fetchSubmodules = true;

As this is directly related to this PR, I think that is unnecessary.
