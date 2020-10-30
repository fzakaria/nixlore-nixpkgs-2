From: "dbirks" <dbirks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: 2.0.54 -> 2.0.61
Date: Fri, 30 Oct 2020 16:39:13 +0000
Message-ID: <102134.rc515229281@nixpkgs.nixlore.dev>
In-Reply-To: <102134.rc514929317@nixpkgs.nixlore.dev>
References: <102134@nixpkgs.nixlore.dev> <102134.rc514929317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102134#discussion_r515229281
X-GitHub-Login: dbirks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
> @@ -29,13 +29,13 @@ let
>  in
>  with py.pkgs; buildPythonApplication rec {
>    pname = "awscli2";
> -  version = "2.0.54"; # N.B: if you change this, change botocore to a matching version too
> +  version = "2.0.61"; # N.B: if you change this, change botocore to a matching version too

I think botocore is still on a 1.x.x release ([link here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/botocore/default.nix#L15)) to match the current awscli v1. 

> N.B: if you change this, change botocore to a matching version too

I believe this is a note to change the version in the override at the top, to match what v2 of the aws-cli currently requires ([link](https://github.com/aws/aws-cli/blob/v2/setup.cfg#L7)) :v:
