From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Python fbprophet
Date: Sun, 28 Jun 2020 04:50:47 +0000
Message-ID: <91701.rc446600005@nixpkgs.nixlore.dev>
In-Reply-To: <91701.patch.87d536aa154a@nixpkgs.nixlore.dev>
References: <91701@nixpkgs.nixlore.dev> <91701.patch.87d536aa154a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91701#discussion_r446600005
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/facebook-sdk/default.nix b/pkgs/development/python-modules/facebook-sdk/default.nix
> @@ -11,7 +11,7 @@ buildPythonPackage rec {
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "138grz0n6plzdqgi4h6hhszf58bsvx9v76cwj51g1nd3kvkd5g6a";
> +    sha256 = "1dx39krafb6cdnd7h5vgwmw4y075s6k3d31a6vhwvqhmdig3294h";
>    };

this should have a corresponding version bump. not sure why just the sha would change
