From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch-lightning: add missing torchmetrics dependency
Date: Tue, 10 May 2022 09:45:19 +0000
Message-ID: <172300.rc869039662@nixpkgs.nixlore.dev>
In-Reply-To: <172300.rc869030768@nixpkgs.nixlore.dev>
References: <172300@nixpkgs.nixlore.dev> <172300.rc869030768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172300#discussion_r869039662
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-deprecate/default.nix b/pkgs/development/python-modules/py-deprecate/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    scikit-learn
> +  ];
> +
> +  meta = with lib; {
> +    description = "A python module for marking deprecated functions or classes and re-routing to the new successors' instance. Used by torchmetrics";
> +    homepage = "https://borda.github.io/pyDeprecate/";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [

> Please put maintainers into one line.

That'd spoil the git-blame next time someone extends the list
