From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: 2.0.54 -> 2.0.61
Date: Fri, 30 Oct 2020 18:33:40 +0000
Message-ID: <102134.rc515302688@nixpkgs.nixlore.dev>
In-Reply-To: <102134.rc514929317@nixpkgs.nixlore.dev>
References: <102134@nixpkgs.nixlore.dev> <102134.rc514929317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102134#discussion_r515302688
X-GitHub-Login: SuperSandro2000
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

Can we maybe clarify this that the overwrite in the top is meant?
