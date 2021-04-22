From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pynx584: init at 0.6
Date: Thu, 22 Apr 2021 22:11:05 +0000
Message-ID: <120272.rc618770253@nixpkgs.nixlore.dev>
In-Reply-To: <120272.patch.bc1cd4f3b3d2@nixpkgs.nixlore.dev>
References: <120272@nixpkgs.nixlore.dev> <120272.patch.bc1cd4f3b3d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120272#discussion_r618770253
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynx584/default.nix b/pkgs/development/python-modules/pynx584/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    flask
> +    prettytable
> +    pyserial
> +    requests
> +    stevedore
> +  ];
> +
> +  # No GitHub releases available, tests are not present in PyPI release

https://github.com/kk7ds/pynx584/issues/55

It always helps to make upstream aware of our needs. That being said, can you fetch from GitHub and enable tests and let's hope we get the tag on the next update.
