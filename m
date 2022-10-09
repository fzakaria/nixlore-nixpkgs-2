From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3.pkgs.linien: init at 0.5.3
Date: Sun, 09 Oct 2022 09:15:21 +0000
Message-ID: <195144.rc990760720@nixpkgs.nixlore.dev>
In-Reply-To: <195144.rc990709773@nixpkgs.nixlore.dev>
References: <195144@nixpkgs.nixlore.dev> <195144.rc990709773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195144#discussion_r990760720
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyrp3/default.nix b/pkgs/development/python-modules/pyrp3/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  postBuild = ''
> +    python setup.py lib_build
> +  '';
> +  preInstall = ''
> +    python setup.py lib_install
> +  '';
> +  # No tests
> +  doCheck = false;

> `pythonImportsCheck` though?

Thanks for the reminder, it pointed out that there were issues in the result.
