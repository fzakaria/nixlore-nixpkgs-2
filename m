From: "wesnel" <wesnel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-basicauth: init at 0.2.0
Date: Sat, 06 Aug 2022 00:53:03 +0000
Message-ID: <185090.rc939459662@nixpkgs.nixlore.dev>
In-Reply-To: <185090.rc939458906@nixpkgs.nixlore.dev>
References: <185090@nixpkgs.nixlore.dev> <185090.rc939458906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185090#discussion_r939459662
X-GitHub-Login: wesnel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-basicauth/default.nix b/pkgs/development/python-modules/flask-basicauth/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    })
> +  ];
> +
> +  propagatedBuildInputs = [ flask ];
> +
> +  checkPhase = ''
> +    ${python.interpreter} -m unittest discover
> +  '';

thank you for catching this. i'm still learning!
