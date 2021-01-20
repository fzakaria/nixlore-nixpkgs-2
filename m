From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fix collection 4: substituteInPlace cleanups, pythonPackages.azure-synapse-artifacts: Fix meta
Date: Wed, 20 Jan 2021 21:08:17 +0000
Message-ID: <110210.rc561304363@nixpkgs.nixlore.dev>
In-Reply-To: <110210.patch.601917ea95b4@nixpkgs.nixlore.dev>
References: <110210@nixpkgs.nixlore.dev> <110210.patch.601917ea95b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110210#discussion_r561304363
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/azure-synapse-artifacts/default.nix b/pkgs/development/python-modules/azure-synapse-artifacts/default.nix
> @@ -23,8 +23,8 @@ buildPythonPackage rec {
>    pythonImportsCheck = [ "azure.synapse.artifacts" ];
>  
>    meta = with lib; {
> -    description = "CHANGE";
> -    homepage = "https://github.com/CHANGE/azure-synapse-artifacts/";
> +    description = "Microsoft Azure Synapse Artifacts Client Library for Python";
> +    homepage = "https://github.com/Azure/azure-sdk-for-python";

oops... thanks
