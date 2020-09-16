From: "StephenWithPH" <StephenWithPH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pydrive2: init at 1.10.0
Date: Wed, 16 Sep 2020 00:31:49 +0000
Message-ID: <97415.rc489092337@nixpkgs.nixlore.dev>
In-Reply-To: <97415.rc485125236@nixpkgs.nixlore.dev>
References: <97415@nixpkgs.nixlore.dev> <97415.rc485125236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97415#discussion_r489092337
X-GitHub-Login: StephenWithPH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydrive2/default.nix b/pkgs/development/python-modules/pydrive2/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, python3 }:
> +
> +python3.pkgs.buildPythonPackage rec {

@jonringer ... thoughts?
