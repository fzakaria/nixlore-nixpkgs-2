From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] online-judge-tools: init at 11.5.1
Date: Tue, 16 Nov 2021 16:35:17 +0000
Message-ID: <146267.rc750458156@nixpkgs.nixlore.dev>
In-Reply-To: <146267.patch.49156e2d1817@nixpkgs.nixlore.dev>
References: <146267@nixpkgs.nixlore.dev> <146267.patch.49156e2d1817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146267#discussion_r750458156
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/online-judge-api-client/default.nix b/pkgs/development/python-modules/online-judge-api-client/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit version format;
> +    pname = "online_judge_api_client";
> +    dist = "py3";
> +    python = "py3";
> +    sha256 = "932dafa971d0cd3ebdb7444e049dc0719f87b93123af020e4d3d1bbe499e9142";
> +  };

I would really prefer to use the source over the wheel: https://github.com/online-judge-tools/oj
