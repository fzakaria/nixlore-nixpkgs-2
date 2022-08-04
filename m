From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [DRAFT] python310Packages.faraday-plugins: Enable more tests
Date: Thu, 04 Aug 2022 07:46:07 +0000
Message-ID: <183649.rc937456673@nixpkgs.nixlore.dev>
In-Reply-To: <183649.patch.ca6ee3b8906c@nixpkgs.nixlore.dev>
References: <183649@nixpkgs.nixlore.dev> <183649.patch.ca6ee3b8906c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183649#discussion_r937456673
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/faraday-plugins/default.nix b/pkgs/development/python-modules/faraday-plugins/default.nix
> @@ -40,20 +41,10 @@ buildPythonPackage rec {
>    ];
>  
>    checkInputs = [
> +    faraday

This module requires [Faraday (Open Source Vulnerability Management Platform)](https://github.com/infobyte/faraday) not FaradayRF.
