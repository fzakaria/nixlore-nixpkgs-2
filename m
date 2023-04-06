From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.oca-port: init at 0.13
Date: Thu, 06 Apr 2023 12:30:08 +0000
Message-ID: <224626.rc1159735332@nixpkgs.nixlore.dev>
In-Reply-To: <224626.rc1157092347@nixpkgs.nixlore.dev>
References: <224626@nixpkgs.nixlore.dev> <224626.rc1157092347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224626#discussion_r1159735332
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

Ah sorry, it was building locally and that's why it was confusing to me. Changed now.
