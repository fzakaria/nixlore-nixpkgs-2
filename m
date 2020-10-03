From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.localzone: Downgrade dnspython dependency
Date: Sat, 03 Oct 2020 19:25:05 +0000
Message-ID: <99496.rc499175005@nixpkgs.nixlore.dev>
In-Reply-To: <99496.patch.7a85f34d7a40@nixpkgs.nixlore.dev>
References: <99496@nixpkgs.nixlore.dev> <99496.patch.7a85f34d7a40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99496#discussion_r499175005
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/localzone/default.nix b/pkgs/development/python-modules/localzone/default.nix
> @@ -17,7 +29,7 @@ buildPythonPackage rec {
>      sha256 = "154l7qglsm4jrhqddvlas8cgl9qm2z4dzihv05jmsyqjikcmfwk8";
>    };
>  
> -  propagatedBuildInputs = [ dnspython sphinx ];
> +  propagatedBuildInputs = [ py.pkgs.dnspython sphinx ];

```suggestion
  propagatedBuildInputs = [ dnspython_1 sphinx ];
```
