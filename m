From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fava: add missing dependency on setuptools-scm
Date: Fri, 02 Apr 2021 18:32:48 +0000
Message-ID: <118218.rc606363194@nixpkgs.nixlore.dev>
In-Reply-To: <118218.rc606220275@nixpkgs.nixlore.dev>
References: <118218@nixpkgs.nixlore.dev> <118218.rc606220275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118218#discussion_r606363194
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/fava/default.nix b/pkgs/applications/office/fava/default.nix
> @@ -13,6 +13,7 @@ buildPythonApplication rec {
>    };
>  
>    checkInputs = [ python3.pkgs.pytest ];

Not converting that right now.
