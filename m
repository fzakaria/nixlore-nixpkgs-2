From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Tue, 18 Jul 2023 21:03:36 +0000
Message-ID: <240498.rc1267303978@nixpkgs.nixlore.dev>
In-Reply-To: <240498.rc1266040580@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev> <240498.rc1266040580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1267303978
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/redist/find_outputs/find_outputs/utilities.py b/pkgs/development/compilers/cudatoolkit/redist/find_outputs/find_outputs/utilities.py
> @@ -0,0 +1,71 @@
> [...]
> +            "sha256",
> +            "--expected-hash",
> +            release.sha256,
> +            url,
> +        ],
> +        capture_output=True,
> +    )
> +    result.check_returncode()

https://github.com/ConnorBaker/cuda-redist-find-features/commit/05765c20e502df7934fc1464a83dcfadcbc50b5d
