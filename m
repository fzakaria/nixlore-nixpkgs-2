From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.riscof: init 1.25.2
Date: Fri, 03 Feb 2023 01:37:58 +0000
Message-ID: <213832.rc1095261634@nixpkgs.nixlore.dev>
In-Reply-To: <213832.patch.032d4bbc8856@nixpkgs.nixlore.dev>
References: <213832@nixpkgs.nixlore.dev> <213832.patch.032d4bbc8856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213832#discussion_r1095261634
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mbstrdecoder/default.nix b/pkgs/development/python-modules/mbstrdecoder/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  pname = "mbstrdecoder";
> +  version = "1.1.1";
> +
> +  propagatedBuildInputs = [ chardet ];
> +
> +  checkInputs = [ pytestCheckHook faker ];
> +
> +  src = fetchFromGitHub {

Same.
