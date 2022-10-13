From: "Net-Mist" <Net-Mist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fsspec: 2022.5.0 -> 2022.8.2
Date: Thu, 13 Oct 2022 08:36:11 +0000
Message-ID: <195701.rc994332688@nixpkgs.nixlore.dev>
In-Reply-To: <195701.rc994211657@nixpkgs.nixlore.dev>
References: <195701@nixpkgs.nixlore.dev> <195701.rc994211657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195701#discussion_r994332688
X-GitHub-Login: Net-Mist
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

Hello !
Thanks for the feedback ! I've updated gcsfs.
I didn't run `nixpkgs-review rev HEAD` because there are way too many packages to rebuild for my poor computer (and big one like caffe). So instead I run 

```sh
nixpkgs-review rev HEAD  \
-p python310Packages.fsspec \
-p python3.10-gcsfs \
-p python3.10-ocifs \
-p python3.10-ossfs \
-p python3.10-s3fs \
-p python39Packages.fsspec \
-p python3.9-gcsfs \
-p python3.9-ocifs \
-p python3.9-ossfs \
-p python3.9-s3fs
```
And all tests pass. Do you think I am missing important packages ?
