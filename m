From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] toil: init at 5.4.0
Date: Wed, 21 Jul 2021 11:28:08 +0000
Message-ID: <130897.rc673889698@nixpkgs.nixlore.dev>
In-Reply-To: <130897.patch.aee461ddb4cd@nixpkgs.nixlore.dev>
References: <130897@nixpkgs.nixlore.dev> <130897.patch.aee461ddb4cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130897#discussion_r673889698
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/toil/default.nix b/pkgs/applications/science/misc/toil/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  ];
> +  checkInputs = with python3Packages; [ pytestCheckHook ];
> +
> +  pytestFlagsArray = [ "src/toil/test" ];
> +  pythonImportsCheck = [ "toil" ];
> +
> +  meta = with lib; {
> +    homepage = "http://toil.ucsc-cgl.org";

```suggestion
    homepage = "https://toil.ucsc-cgl.org/";
```
