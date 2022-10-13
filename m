From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fsspec: 2022.5.0 -> 2022.8.2
Date: Thu, 13 Oct 2022 06:31:33 +0000
Message-ID: <195701.rc994211657@nixpkgs.nixlore.dev>
In-Reply-To: <195701.patch.e854949024f3@nixpkgs.nixlore.dev>
References: <195701@nixpkgs.nixlore.dev> <195701.patch.e854949024f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195701#discussion_r994211657
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fsspec/default.nix b/pkgs/development/python-modules/fsspec/default.nix
> @@ -17,7 +17,7 @@
>  
>  buildPythonPackage rec {
>    pname = "fsspec";
> -  version = "2022.5.0";
> +  version = "2022.8.2";

It's usually required to update [`gcsfs`](https://github.com/fsspec/gcsfs/blob/main/requirements.txt#L6) and others in the process.
