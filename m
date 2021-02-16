From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sagemaker
Date: Tue, 16 Feb 2021 23:23:29 +0000
Message-ID: <113338.rc577209147@nixpkgs.nixlore.dev>
In-Reply-To: <113338.patch.29294210ab89@nixpkgs.nixlore.dev>
References: <113338@nixpkgs.nixlore.dev> <113338.patch.29294210ab89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113338#discussion_r577209147
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sagemaker/default.nix b/pkgs/development/python-modules/sagemaker/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  doCheck = false;
> +
> +  propagatedBuildInputs = [ attrs boto3 google-pasta importlib-metadata numpy protobuf protobuf3-to-dict smdebug-rulesconfig ];
> +
> +  meta = with lib; {
> +    description =
> +      "Library for training and deploying machine learning models on Amazon SageMaker";

```suggestion
    description = "Library for training and deploying machine learning models on Amazon SageMaker";
```
