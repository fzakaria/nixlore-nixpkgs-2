From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cwltool: init at 3.1.20210628163208
Date: Wed, 21 Jul 2021 23:33:44 +0000
Message-ID: <130903.rc674411395@nixpkgs.nixlore.dev>
In-Reply-To: <130903.patch.3f24366cdad9@nixpkgs.nixlore.dev>
References: <130903@nixpkgs.nixlore.dev> <130903.patch.3f24366cdad9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130903#discussion_r674411395
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/cwltool/default.nix b/pkgs/applications/science/misc/cwltool/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    psutil
> +    pydot
> +    schema-salad
> +    shellescape
> +    typing-extensions
> +  ];
> +
> +  doCheck = false; # hard to setup

Please explain why.

Can we add an pythonImportsCheck instead?
