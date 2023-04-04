From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.oca-port: init at 0.13
Date: Tue, 04 Apr 2023 11:36:10 +0000
Message-ID: <224626.rc1157115714@nixpkgs.nixlore.dev>
In-Reply-To: <224626.rc1157092347@nixpkgs.nixlore.dev>
References: <224626@nixpkgs.nixlore.dev> <224626.rc1157092347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224626#discussion_r1157115714
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oca-port/default.nix b/pkgs/development/python-modules/oca-port/default.nix
> @@ -0,0 +1,45 @@
> +{
> +  buildPythonPackage,
> +  click,
> +  fetchPypi,
> +  GitPython,

It's a dependency: https://github.com/OCA/oca-port/blob/cebdc50f06268500783ec5667d6780e6a549d3a9/pyproject.toml#L18
