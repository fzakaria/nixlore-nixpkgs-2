From: "gfrascadorio" <gfrascadorio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleuthkit: add build for JNI libraries
Date: Thu, 23 Sep 2021 21:54:30 +0000
Message-ID: <138894.rc715181949@nixpkgs.nixlore.dev>
In-Reply-To: <138894.rc713707852@nixpkgs.nixlore.dev>
References: <138894@nixpkgs.nixlore.dev> <138894.rc713707852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138894#discussion_r715181949
X-GitHub-Login: gfrascadorio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/sleuthkit/default.nix b/pkgs/tools/system/sleuthkit/default.nix
> @@ -1,9 +1,47 @@
> [...]
> +        owner = "sleuthkit";
> +        repo = "sleuthkit";
> +        rev = "${pname}-${version}";
> +        sha256 = "sha256:1dh06k8grrj3wcx3h9m490p69bw41dz6cv8j5j1drpldmv67k3ki";
> +    };
> +
> +    IVY_HOME = "/build/.ant";
> +    phases = "unpackPhase buildPhase installPhase";

Ok. I've unset phases and used dontConfigure = true;
