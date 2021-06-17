From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.doorbirdpy: init at 2.1.0
Date: Thu, 17 Jun 2021 14:50:00 +0000
Message-ID: <127205.rc653639927@nixpkgs.nixlore.dev>
In-Reply-To: <127205.patch.704c1e57085c@nixpkgs.nixlore.dev>
References: <127205@nixpkgs.nixlore.dev> <127205.patch.704c1e57085c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127205#discussion_r653639927
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/doorbirdpy/default.nix b/pkgs/development/python-modules/doorbirdpy/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    sha256 = "ed0e94953cdf96111c7f73c5fcf358f65dc0ff5e47f63fc057bf18ca7512e606";
> +  };
> +
> +  propagatedBuildInputs = [
> +    requests
> +  ];
> +
> +  # no tests on PyPI, no tags on GitLab

Let's hope that the tests get added to the PyPI release or the source is tagged.

https://gitlab.com/klikini/doorbirdpy/-/issues/3
