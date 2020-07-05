From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tubeup: init at 0.0.19
Date: Sun, 05 Jul 2020 23:34:37 +0000
Message-ID: <92387.rc449931054@nixpkgs.nixlore.dev>
In-Reply-To: <92387.rc449930443@nixpkgs.nixlore.dev>
References: <92387@nixpkgs.nixlore.dev> <92387.rc449930443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92387#discussion_r449931054
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tubeup/default.nix b/pkgs/development/python-modules/tubeup/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace setup.py --replace "docopt==0.6.2" "docopt"
> +  '';
> +
> +  propagatedBuildInputs = [ internetarchive docopt youtube-dl ];
> +

Thanks for reviewing! I think upstream tests are broken. I'll try to submit a patch later, and update this PR.
