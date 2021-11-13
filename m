From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] copier: init at 7.0.1
Date: Sat, 13 Nov 2021 00:16:55 +0000
Message-ID: <145528.rc748651094@nixpkgs.nixlore.dev>
In-Reply-To: <145528.patch.9dd9b48710cc@nixpkgs.nixlore.dev>
References: <145528@nixpkgs.nixlore.dev> <145528.patch.9dd9b48710cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145528#discussion_r748651094
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyyaml-include/default.nix b/pkgs/development/python-modules/pyyaml-include/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    sha256 = "2343c4dad744d3ce907ec50683b29b4383c7c967f142275bdad8ed56d4de9d94";
> +  };
> +
> +  nativeBuildInputs = [
> +    pyyaml
> +    setuptools-scm
> +    setuptools-scm-git-archive
> +    toml

That should be part of setuptools-scm actually.
