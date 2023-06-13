From: "cbourjau" <cbourjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxruntime: 1.13.1 -> 1.15.1 and build on Darwin
Date: Tue, 13 Jun 2023 07:05:17 +0000
Message-ID: <226734.rc1227628209@nixpkgs.nixlore.dev>
In-Reply-To: <226734.rc1225360647@nixpkgs.nixlore.dev>
References: <226734@nixpkgs.nixlore.dev> <226734.rc1225360647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226734#discussion_r1227628209
X-GitHub-Login: cbourjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -1,59 +1,107 @@
> [...]
> +    rev = "v2.4.1";
> +    sha256 = "sha256-BYL7wxsYRI45l8C3VwxYIIocn5TzJnBtU0UZ9pHwwZw=";
> +  };
> +
> +  eigen = fetchFromGitLab {
> +    owner = "libeigen";
> +    repo = "eigen";
> +    # This commit is not part of master or any release!

Thanks! The build error is (collapsed) in the above message.
