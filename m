From: "jackgerrits" <jackgerrits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vowpal-wabbit: init at 8.9.2
Date: Wed, 17 Mar 2021 21:15:39 +0000
Message-ID: <116645.rc596388081@nixpkgs.nixlore.dev>
In-Reply-To: <116645.rc596382589@nixpkgs.nixlore.dev>
References: <116645@nixpkgs.nixlore.dev> <116645.rc596382589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116645#discussion_r596388081
X-GitHub-Login: jackgerrits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/machine-learning/vowpal-wabbit/default.nix b/pkgs/applications/science/machine-learning/vowpal-wabbit/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  src =
> +    fetchFromGitHub {
> +      owner = "VowpalWabbit";
> +      repo = "vowpal_wabbit";
> +      rev = version;
> +      sha256 = "0np11nvxvbxgfdlm4q07lw7zni6mm4l93bf7pj0rif7fz15k8f3l";
> +      fetchSubmodules = true;

I also removed `fetchSubmodules = true;` now the dep is done through `buildInputs`
