From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flowtime: init at 3.0
Date: Mon, 24 Apr 2023 09:53:38 +0000
Message-ID: <227553.rc1175052301@nixpkgs.nixlore.dev>
In-Reply-To: <227553.rc1174654441@nixpkgs.nixlore.dev>
References: <227553@nixpkgs.nixlore.dev> <227553.rc1174654441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227553#discussion_r1175052301
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/flowtime/default.nix b/pkgs/applications/misc/flowtime/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  pname = "flowtime";
> +  version = "3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Diego-Ivan";
> +    repo = "Flowtime";
> +    rev = "v${version}";
> +    sha256 = "sha256-op643yU7KdkTO9hT0iYTIqBP4oPe0MT1R5I3FAtN0/I=";

Done.
