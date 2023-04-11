From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulldown-cmark: init at 0.9.2
Date: Tue, 11 Apr 2023 08:41:07 +0000
Message-ID: <217765.rc1162487118@nixpkgs.nixlore.dev>
In-Reply-To: <217765.rc1162144661@nixpkgs.nixlore.dev>
References: <217765@nixpkgs.nixlore.dev> <217765.rc1162144661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217765#discussion_r1162487118
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/pulldown-cmark/default.nix b/pkgs/tools/typesetting/pulldown-cmark/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  inherit pname version;
> +
> +  src = fetchFromGitHub {
> +    inherit owner;
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-AAb+dSJ1oSRuvWu47VvzCeB6pQE6/+u69io2FsZoZHM=";
> +  };

I was thinking if I remove the owner variable I might as well condense the other part a bit. rec vs let in does not really matter here and the infinite recursion part applies more to bigger files and functions.
