From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: 2.1.17 -> 2.1.29
Date: Sat, 06 Mar 2021 19:03:44 +0000
Message-ID: <115280.rc588918242@nixpkgs.nixlore.dev>
In-Reply-To: <115280.patch.6f4b61d2ce39@nixpkgs.nixlore.dev>
References: <115280@nixpkgs.nixlore.dev> <115280.patch.6f4b61d2ce39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115280#discussion_r588918242
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
> @@ -83,7 +79,8 @@ with py.pkgs; buildPythonApplication rec {
>    passthru.python = py; # for aws_shell
>  
>    meta = with lib; {
> -    homepage = "https://docs.aws.amazon.com/cli/latest/userguide/install-cliv2.html";
> +    homepage =
> +      "https://docs.aws.amazon.com/cli/latest/userguide/install-cliv2.html";

```suggestion
    homepage = "https://docs.aws.amazon.com/cli/latest/userguide/install-cliv2.html";
```
