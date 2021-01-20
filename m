From: "jacg" <jacg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pytest-instafail: init at 0.4.2
Date: Wed, 20 Jan 2021 12:35:01 +0000
Message-ID: <110138.rc560926188@nixpkgs.nixlore.dev>
In-Reply-To: <110138.rc560881725@nixpkgs.nixlore.dev>
References: <110138@nixpkgs.nixlore.dev> <110138.rc560881725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110138#discussion_r560926188
X-GitHub-Login: jacg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-instafail/default.nix b/pkgs/development/python-modules/pytest-instafail/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  checkInputs = [ pytestCheckHook ];
> +
> +  meta = {
> +    description = "pytest plugin that shows failures and errors instantly instead of waiting until the end of test session";
> +    homepage = "https://github.com/pytest-dev/pytest-instafail";
> +    license = lib.licenses.free;

Hmm, indeed. I was fooled by the fact that "BSD" doesn't appear anywhere in the licence file.
