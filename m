From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: 2.6.2.2 -> 2.6.3
Date: Tue, 14 Feb 2023 00:21:36 +0000
Message-ID: <213896.rc1105156549@nixpkgs.nixlore.dev>
In-Reply-To: <213896.rc1104231752@nixpkgs.nixlore.dev>
References: <213896@nixpkgs.nixlore.dev> <213896.rc1104231752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213896#discussion_r1105156549
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/agda/default.nix b/pkgs/build-support/agda/default.nix
> @@ -81,6 +81,9 @@ let
>            runHook postInstall
>          '';
>  
> +        # see https://github.com/NixOS/nixpkgs/issues/172752
> +        LC_ALL = "C.UTF-8";

Okay, will try that!
