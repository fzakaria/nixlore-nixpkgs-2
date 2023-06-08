From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-pw: init at 2.6.0
Date: Thu, 08 Jun 2023 06:20:39 +0000
Message-ID: <235918.rc1222508830@nixpkgs.nixlore.dev>
In-Reply-To: <235918@nixpkgs.nixlore.dev>
References: <235918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235918#discussion_r1222508830
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-pw/default.nix b/pkgs/applications/version-management/git-pw/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    requests
> +    tabulate
> +    pbr
> +  ];
> +
> +  nativeCheckInputs = with python3.pkgs; [
> +    pytest
> +    pytest-cov

Please patch the coverage parts out as those don't add value for us. E.g., `--cov=git_pw --cov-report`.
