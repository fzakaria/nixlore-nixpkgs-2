From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: 2.1.17 -> 2.1.29
Date: Sat, 06 Mar 2021 19:03:38 +0000
Message-ID: <115280.rc588918234@nixpkgs.nixlore.dev>
In-Reply-To: <115280.patch.6f4b61d2ce39@nixpkgs.nixlore.dev>
References: <115280@nixpkgs.nixlore.dev> <115280.patch.6f4b61d2ce39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115280#discussion_r588918234
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
> @@ -26,16 +21,17 @@ let
> [...]
> -in
> -with py.pkgs; buildPythonApplication rec {
> +in with py.pkgs;
> +buildPythonApplication rec {
>    pname = "awscli2";
> -  version = "2.1.17"; # N.B: if you change this, change botocore to a matching version too
> +  version =
> +    "2.1.29"; # N.B: if you change this, change botocore to a matching version too

```suggestion
  version = "2.1.29"; # N.B: if you change this, change botocore to a matching version too
```
