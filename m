From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] awscli: 1.19.12 -> 1.19.15
Date: Fri, 26 Feb 2021 19:40:45 +0000
Message-ID: <114398.rc583875013@nixpkgs.nixlore.dev>
In-Reply-To: <114398.patch.b4ac1d78fa80@nixpkgs.nixlore.dev>
References: <114398@nixpkgs.nixlore.dev> <114398.patch.b4ac1d78fa80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114398#discussion_r583875013
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awscli/default.nix b/pkgs/tools/admin/awscli/default.nix
> @@ -28,11 +28,11 @@ let
>  in
>  with py.pkgs; buildPythonApplication rec {
>    pname = "awscli";
> -  version = "1.19.12"; # N.B: if you change this, change botocore to a matching version too
> +  version = "1.19.16"; # N.B: if you change this, change botocore to a matching version too

```suggestion
  version = "1.19.16"; # N.B: if you change this, change botocore and boto3 to a matching version
```
