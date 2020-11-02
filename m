From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Unbreak paperspace
Date: Mon, 02 Nov 2020 09:14:53 +0000
Message-ID: <102424.rc515831543@nixpkgs.nixlore.dev>
In-Reply-To: <102424.patch.47b09071f7df@nixpkgs.nixlore.dev>
References: <102424@nixpkgs.nixlore.dev> <102424.patch.47b09071f7df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102424#discussion_r515831543
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/click-help-colors/default.nix b/pkgs/development/python-modules/click-help-colors/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    inherit pname version;
> +    sha256 = "EZ5fr2nPyRnJlcWWIyasj9h/EeVqNxr1lOPf2EWPTG4=";
> +  };
> +
> +  propagatedBuildInputs = [ click ];
> +
> +  # tries to use /homeless-shelter to mimic container usage, etc
> +  doCheck = false;

Can you do importCheck instead?
