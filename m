From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake-format: 0.6.11 -> 0.6.13
Date: Fri, 21 Aug 2020 00:47:42 +0000
Message-ID: <95844.rc474347472@nixpkgs.nixlore.dev>
In-Reply-To: <95844.patch.899f0d924c3b@nixpkgs.nixlore.dev>
References: <95844@nixpkgs.nixlore.dev> <95844.patch.899f0d924c3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95844#discussion_r474347472
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cmake-format/default.nix b/pkgs/development/tools/cmake-format/default.nix
> @@ -10,12 +10,15 @@
>  
>  buildPythonApplication rec {
>    pname = "cmake-format";
> -  version = "0.6.11";
> +  version = "0.6.13";
> +  # The source distribution does not build because of missing files.

I think we should package `cmakelang` and add an alias to `cmake-format`
