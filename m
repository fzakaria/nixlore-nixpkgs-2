From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.oca-port: init at 0.13
Date: Tue, 04 Apr 2023 12:21:13 +0000
Message-ID: <224626.rc1157163348@nixpkgs.nixlore.dev>
In-Reply-To: <224626.rc1157092347@nixpkgs.nixlore.dev>
References: <224626@nixpkgs.nixlore.dev> <224626.rc1157092347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224626#discussion_r1157163348
X-GitHub-Login: natsukium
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

Yes, GitPython is `gitpython` in nixpkgs.
This causes the build to fail.
