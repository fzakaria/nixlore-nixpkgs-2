From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovmfvartool: use as a python package
Date: Fri, 09 Sep 2022 16:44:46 +0000
Message-ID: <189869.rc967273140@nixpkgs.nixlore.dev>
In-Reply-To: <189869.rc967251379@nixpkgs.nixlore.dev>
References: <189869@nixpkgs.nixlore.dev> <189869.rc967251379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189869#discussion_r967273140
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23280,8 +23280,6 @@ with pkgs;
>      tpmSupport = true;
>    };
>  
> -  ovmfvartool = callPackage ../applications/virtualization/ovmfvartool { };

it was included only a few days ago. I don't think this is too bad. I think I'm only consumer for now :D
