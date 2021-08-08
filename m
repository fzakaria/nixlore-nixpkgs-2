From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] New python packages
Date: Sun, 08 Aug 2021 03:05:18 +0000
Message-ID: <133075.rc684706009@nixpkgs.nixlore.dev>
In-Reply-To: <133075.patch.15858a251a3a@nixpkgs.nixlore.dev>
References: <133075@nixpkgs.nixlore.dev> <133075.patch.15858a251a3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133075#discussion_r684706009
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fsspec/default.nix b/pkgs/development/python-modules/fsspec/default.nix
> @@ -14,14 +14,14 @@
> [...]
>    disabled = pythonOlder "3.6";
>  
>    src = fetchFromGitHub {
>      owner = "intake";
>      repo = "filesystem_spec";
>      rev = version;
> -    sha256 = "sha256-2yTjaAuORlZMACKnXkZ6QLMV2o71sPMM2O/bDPaPHD0=";
> +    hash = "sha256-I0oR7qxMCB2egyOx69hY0++H7fzCdK3ZyyzCvP3yXAs=";

Please don't change the hash back and forth. It does not matter if it is sha256 or hash.
