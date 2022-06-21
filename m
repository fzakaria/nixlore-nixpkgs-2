From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pyside2: 5.15.2 -> 5.15.5
Date: Tue, 21 Jun 2022 09:51:41 +0000
Message-ID: <178318.rc902409359@nixpkgs.nixlore.dev>
In-Reply-To: <178318.patch.65af162956a9@nixpkgs.nixlore.dev>
References: <178318@nixpkgs.nixlore.dev> <178318.patch.65af162956a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178318#discussion_r902409359
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1350,11 +1350,6 @@ in {
>      enablePython = true;
>    });
>  
> -  boost169 = toPythonModule (pkgs.boost169.override {

Does that mean we can also drop it from all-packages.nix?
