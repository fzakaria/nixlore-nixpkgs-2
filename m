From: "snnn" <snnn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxruntime: 1.13.1 -> 1.15.1 and build on Darwin
Date: Mon, 12 Jun 2023 17:42:46 +0000
Message-ID: <226734.rc1227031024@nixpkgs.nixlore.dev>
In-Reply-To: <226734.rc1225360647@nixpkgs.nixlore.dev>
References: <226734@nixpkgs.nixlore.dev> <226734.rc1225360647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226734#discussion_r1227031024
X-GitHub-Login: snnn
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

What's the build error? Our latest code uses eigen 3.4.  https://github.com/microsoft/onnxruntime/blob/main/cmake/deps.txt#L52
If there was any problem, it should have been fixed in the main branch.
