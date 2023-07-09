From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.orange3: init at 3.35.0
Date: Sun, 09 Jul 2023 14:38:59 +0000
Message-ID: <241537.rc1257494183@nixpkgs.nixlore.dev>
In-Reply-To: <241537.rc1257388820@nixpkgs.nixlore.dev>
References: <241537@nixpkgs.nixlore.dev> <241537.rc1257388820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241537#discussion_r1257494183
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/baycomp/default.nix b/pkgs/development/python-modules/baycomp/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ numpy scipy scikit-learn matplotlib ];
> +
> +  pythonImportsCheck = [ "baycomp" ];
> +
> +  meta = {
> +    description = "A library for Bayesian comparison of classifiers.";

I really forgot about htis package because `git rebase --interactive` to that commit actually didn't show it's commit to edit xD
