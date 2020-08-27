From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake-format: 0.6.11 -> 0.6.13
Date: Thu, 27 Aug 2020 10:44:53 +0000
Message-ID: <95844.rc478325312@nixpkgs.nixlore.dev>
In-Reply-To: <95844.rc474347472@nixpkgs.nixlore.dev>
References: <95844@nixpkgs.nixlore.dev> <95844.rc474347472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95844#discussion_r478325312
X-GitHub-Login: tobim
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

I think we should wait and see if that name actually sticks and the author follows through with that change.
