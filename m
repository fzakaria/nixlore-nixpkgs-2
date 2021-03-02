From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] awscli: 1.19.17 -> 1.19.18
Date: Tue, 02 Mar 2021 16:36:22 +0000
Message-ID: <114865.rc585722347@nixpkgs.nixlore.dev>
In-Reply-To: <114865.patch.01649d1ead24@nixpkgs.nixlore.dev>
References: <114865@nixpkgs.nixlore.dev> <114865.patch.01649d1ead24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114865#discussion_r585722347
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awscli/default.nix b/pkgs/tools/admin/awscli/default.nix
> @@ -28,11 +28,11 @@ let
>  in
>  with py.pkgs; buildPythonApplication rec {
>    pname = "awscli";
> -  version = "1.19.17"; # N.B: if you change this, change botocore and boto3 o a matching version too
> +  version = "1.19.18"; # N.B: if you change this, change botocore and boto3 o a matching version too

```suggestion
  version = "1.19.18"; # N.B: if you change this, change botocore and boto3 to a matching version too
```
