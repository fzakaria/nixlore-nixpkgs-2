From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btlejack: init at 2.0.0
Date: Sun, 19 Jul 2020 10:56:23 +0000
Message-ID: <92045.rc456893712@nixpkgs.nixlore.dev>
In-Reply-To: <92045.rc449311358@nixpkgs.nixlore.dev>
References: <92045@nixpkgs.nixlore.dev> <92045.rc449311358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92045#discussion_r456893712
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/halo/default.nix b/pkgs/development/python-modules/halo/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    sha256 = "179vmz8wdcp84rm5xj50kycbh2darajb4i3lzfb7r7969qbb1bm8";
> +  };
> +
> +  propagatedBuildInputs = [
> +    log-symbols spinners cursor termcolor colorama six
> +  ];
> +
> +  doCheck = false;

Thanks for your feedback and please excuse the delay on my side.

I have updated the PR to `pythonImportsCheck` the Python packages. I was not able to run the tests because those require internet access.
