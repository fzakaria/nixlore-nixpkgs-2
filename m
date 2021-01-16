From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.uamqp: Fix build on darwin
Date: Sat, 16 Jan 2021 15:42:50 +0000
Message-ID: <109538.rc558932819@nixpkgs.nixlore.dev>
In-Reply-To: <109538.rc558930956@nixpkgs.nixlore.dev>
References: <109538@nixpkgs.nixlore.dev> <109538.rc558930956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109538#discussion_r558932819
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uamqp/default.nix b/pkgs/development/python-modules/uamqp/default.nix
> @@ -18,14 +22,25 @@ buildPythonPackage rec {
>      sha256 = "sha256-zDUFe/yMCThn+qJqDekMrUHEf1glGxBw4pioExLLoqg=";
>    };
>  
> +  # can be removed when https://github.com/Azure/azure-c-shared-utility/pull/499 is in the vendored files

I did the PR afterwards. The files are vendored and the last time I fiddled with patching vendors it took me way to long to get it working. I guess we could do it here but I am lazy right now.
