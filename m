From: "benxiao" <benxiao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlflow-server: fix build
Date: Thu, 04 May 2023 10:46:31 +0000
Message-ID: <229870.rc1184850832@nixpkgs.nixlore.dev>
In-Reply-To: <229870.rc1184836952@nixpkgs.nixlore.dev>
References: <229870@nixpkgs.nixlore.dev> <229870.rc1184836952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229870#discussion_r1184850832
X-GitHub-Login: benxiao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mlflow-server/default.nix b/pkgs/servers/mlflow-server/default.nix
> @@ -5,7 +5,7 @@ let
>  in
>  py.toPythonApplication
>    (py.mlflow.overridePythonAttrs(old: rec {
> -    pname = "mlflow-server";
> +    # pname = "mlflow-server";

sorry.  forgot to push
