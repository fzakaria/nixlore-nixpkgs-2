From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] QMPlay2: init at 20.07.04
Date: Sat, 28 Nov 2020 14:33:17 +0000
Message-ID: <105189.rc532046581@nixpkgs.nixlore.dev>
In-Reply-To: <105189.rc531820836@nixpkgs.nixlore.dev>
References: <105189@nixpkgs.nixlore.dev> <105189.rc531820836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105189#discussion_r532046581
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/qmplay2/default.nix b/pkgs/applications/video/qmplay2/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  inherit pname version;
> +
> +  src = fetchFromGitHub {
> +    owner = "zaps166";
> +    repo = "QMPlay2";
> +    rev = version;
> +    sha256 = "sha256-sUDucxSvsdD2C2FSVrrXeHdNdrjECtJSXVr106OdHzA=";
> +    fetchSubmodules = true;

I have added them
