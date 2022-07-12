From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wakeonlan: 0.41 -> 0.42
Date: Tue, 12 Jul 2022 21:34:33 +0000
Message-ID: <181255.rc919445791@nixpkgs.nixlore.dev>
In-Reply-To: <181255.patch.c17e97b121c6@nixpkgs.nixlore.dev>
References: <181255@nixpkgs.nixlore.dev> <181255.patch.c17e97b121c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181255#discussion_r919445791
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wakeonlan/default.nix b/pkgs/tools/networking/wakeonlan/default.nix
> @@ -2,18 +2,20 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-zCOpp5iNrWwh2knBGWhiEyG9IPAnFRwH5jJLEVLBISM=";
>    };
>  
>    outputs = [ "out" ];
>  
>    nativeBuildInputs = [ installShellFiles ];
> +  # buildInputs = [ perl534Packages.TestPerlCritic perl534Packages.TestPod perl534Packages.TestPodCoverage ];

Should be checkInputs maybe?
