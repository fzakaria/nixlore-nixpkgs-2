From: "slashformotion" <slashformotion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radioboat: init at 0.2.1
Date: Fri, 08 Jul 2022 18:18:35 +0000
Message-ID: <179893.rc917045775@nixpkgs.nixlore.dev>
In-Reply-To: <179893.patch.9104b29c39ce@nixpkgs.nixlore.dev>
References: <179893@nixpkgs.nixlore.dev> <179893.patch.9104b29c39ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179893#discussion_r917045775
X-GitHub-Login: slashformotion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/radioboat/default.nix b/pkgs/applications/audio/radioboat/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    repo = "radioboat";
> +    rev = "v${version}";
> +    sha256 = "sha256-63O2nqT4HIK3Xo8VbNxVs0fwCmh/FUbok4P+nhpe3wI=";
> +  };
> +
> +  vendorSha256 = "sha256-X3KiqaiOQYQBfVckh50C+4oxIVN6gXyNuQtBwGvjdFQ=";
> +
> +  ldflags = [ "-s" "-w" ];

This should be changed to include -X flags
