From: "StephenWithPH" <StephenWithPH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pydrive2: init at 1.10.0
Date: Mon, 13 Dec 2021 01:16:21 +0000
Message-ID: <97415.rc767360757@nixpkgs.nixlore.dev>
In-Reply-To: <97415.rc485125236@nixpkgs.nixlore.dev>
References: <97415@nixpkgs.nixlore.dev> <97415.rc485125236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97415#discussion_r767360757
X-GitHub-Login: StephenWithPH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydrive2/default.nix b/pkgs/development/python-modules/pydrive2/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, python3 }:
> +
> +python3.pkgs.buildPythonPackage rec {

I picked this back up. I think I did all the needful in 0fbbe37022c6c14ee8ab325637f9a6df253f6d22
