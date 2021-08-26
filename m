From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python Package set updates
Date: Thu, 26 Aug 2021 21:44:00 +0000
Message-ID: <135832.rc696998198@nixpkgs.nixlore.dev>
In-Reply-To: <135832@nixpkgs.nixlore.dev>
References: <135832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135832#discussion_r696998198
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/slackclient/default.nix b/pkgs/development/python-modules/slackclient/default.nix
> @@ -19,15 +19,15 @@
>  
>  buildPythonPackage rec {
>    pname = "slackclient";
> -  version = "2.9.3";
> +  version = "3.10.1";

This should stay at 2.9.3 as long as Home Assistant is using it. The module was renamed from `slackclient` to `slack-sdk` with 3.0.0.
