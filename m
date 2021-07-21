From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mnamer: init at 2.5.3
Date: Wed, 21 Jul 2021 11:29:51 +0000
Message-ID: <130902.rc673890726@nixpkgs.nixlore.dev>
In-Reply-To: <130902.patch.0ef6841aaae5@nixpkgs.nixlore.dev>
References: <130902@nixpkgs.nixlore.dev> <130902.patch.0ef6841aaae5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130902#discussion_r673890726
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mnamer/default.nix b/pkgs/applications/misc/mnamer/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  checkInputs = [ python3Packages.pytestCheckHook ];
> +
> +  # disable test that fail (networking, etc)
> +  disabledTests = [
> +    "network"
> +    "e2e"
> +    "test_utils.py"
> +  ];

meta?
