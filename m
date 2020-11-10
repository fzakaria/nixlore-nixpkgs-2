From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.onnx: 1.7.0 -> 1.8.0
Date: Tue, 10 Nov 2020 22:59:05 +0000
Message-ID: <103286.rc520928102@nixpkgs.nixlore.dev>
In-Reply-To: <103286.rc520825189@nixpkgs.nixlore.dev>
References: <103286@nixpkgs.nixlore.dev> <103286.rc520825189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103286#discussion_r520928102
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/onnx/default.nix b/pkgs/development/python-modules/onnx/default.nix
> @@ -18,7 +18,7 @@
>  
>  buildPythonPackage rec {
>    pname = "onnx";
> -  version = "1.7.0";
> +  version = "1.8.0";
>  
>    # Due to Protobuf packaging issues this build of Onnx with Python 2 gives
>    # errors on import.

I'll apply this
