From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cudatoolkit: introduce 11.8.0
Date: Thu, 06 Oct 2022 20:05:11 +0000
Message-ID: <194705.rc989437950@nixpkgs.nixlore.dev>
In-Reply-To: <194705.rc988815325@nixpkgs.nixlore.dev>
References: <194705@nixpkgs.nixlore.dev> <194705.rc988815325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194705#discussion_r989437950
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/extension.nix b/pkgs/development/libraries/science/math/cudnn/extension.nix
> @@ -15,6 +15,8 @@ final: prev: let
>  
>    majorMinorPatch = str: lib.concatStringsSep "." (lib.take 3 (lib.splitVersion str));
>  
> +  major = str: lib.concatStringsSep "." (lib.take 1 (lib.splitVersion str));

yes, I'll change it for simplicity
