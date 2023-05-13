From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.tensorboard: fix build
Date: Sat, 13 May 2023 14:56:37 +0000
Message-ID: <231669.rc1192996806@nixpkgs.nixlore.dev>
In-Reply-To: <231669.patch.ab017cbb2459@nixpkgs.nixlore.dev>
References: <231669@nixpkgs.nixlore.dev> <231669.patch.ab017cbb2459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231669#discussion_r1192996806
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorboard/default.nix b/pkgs/development/python-modules/tensorboard/default.nix
> @@ -26,7 +26,7 @@ buildPythonPackage rec {
>    pname = "tensorboard";
>    version = "2.11.0";
>    format = "wheel";
> -  disabled = pythonOlder "3.6" || pythonAtLeast "3.11";

Why is it disabled for python >=3.11? When can we remove this constraint? Let's please add a comment here clarifying what's going on (ideally with a link to a GitHub issue, etc)
