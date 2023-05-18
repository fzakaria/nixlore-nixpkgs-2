From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.qcodes: init at 0.38.1 and added dependencies
Date: Thu, 18 May 2023 21:21:23 +0000
Message-ID: <231548.rc1198318873@nixpkgs.nixlore.dev>
In-Reply-To: <231548.patch.6b6d9477169f@nixpkgs.nixlore.dev>
References: <231548@nixpkgs.nixlore.dev> <231548.patch.6b6d9477169f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231548#discussion_r1198318873
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stringparser/default.nix b/pkgs/development/python-modules/stringparser/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  meta = with lib; {
> +    description = "Easy to use pattern matching and information extraction";
> +    homepage = "https://github.com/hgrecco/stringparser";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ ];

same here
