From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tlsprofiler: init at 1.0
Date: Tue, 14 Sep 2021 04:22:41 +0000
Message-ID: <91380.rc707897787@nixpkgs.nixlore.dev>
In-Reply-To: <91380.patch.077d3918a7ab@nixpkgs.nixlore.dev>
References: <91380@nixpkgs.nixlore.dev> <91380.patch.077d3918a7ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91380#discussion_r707897787
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tlsprofiler/tlsprofiler-setup-requirements.patch b/pkgs/development/python-modules/tlsprofiler/tlsprofiler-setup-requirements.patch
> @@ -0,0 +1,23 @@
> [...]
> +     install_requires=[
> +         'requests',
> +-        'sslyze @ git+https://github.com/fabian-hk/sslyze.git@tls_profiler#egg=sslyze',
> ++        'sslyze',
> ++        'cryptography',
> +     ],
> + )
> +

I think this patch would be easier with just two substituteInPlace's.
