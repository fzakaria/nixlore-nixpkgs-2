From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pyarrow: disable failing test
Date: Fri, 30 Dec 2022 08:02:48 +0000
Message-ID: <208284.rc1059282062@nixpkgs.nixlore.dev>
In-Reply-To: <208284.rc1059258265@nixpkgs.nixlore.dev>
References: <208284@nixpkgs.nixlore.dev> <208284.rc1059258265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208284#discussion_r1059282062
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycarwings2/default.nix b/pkgs/development/python-modules/pycarwings2/default.nix
> @@ -20,7 +20,7 @@ buildPythonPackage rec {
>      owner = "filcole";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "04k1la7wix6sp668nqpwdhd3057b2bzcz7h2b9a57cxlifl8pjxf";
> +    sha256 = "04k1la2wix6sp668nqpwdhd3057b2bzcz7h2b9a57cxlifl8pjxf";

No, removed.
