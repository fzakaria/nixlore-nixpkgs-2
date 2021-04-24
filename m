From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] timeline: init at 2.4.0
Date: Sat, 24 Apr 2021 09:14:03 +0000
Message-ID: <120453.rc619633258@nixpkgs.nixlore.dev>
In-Reply-To: <120453.rc619528331@nixpkgs.nixlore.dev>
References: <120453@nixpkgs.nixlore.dev> <120453.rc619528331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120453#discussion_r619633258
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysvg-py3/default.nix b/pkgs/development/python-modules/pysvg-py3/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  checkPhase = ''
> +    runHook preCheck
> +    mkdir testoutput
> +    ${python.interpreter} sample/tutorial.py
> +    runHook postCheck
> +  '';

i just added it...
