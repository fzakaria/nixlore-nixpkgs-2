From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katago: 1.6.0 -> 1.6.1
Date: Fri, 28 Aug 2020 17:50:08 +0000
Message-ID: <96384.rc479451664@nixpkgs.nixlore.dev>
In-Reply-To: <96384.rc479447801@nixpkgs.nixlore.dev>
References: <96384@nixpkgs.nixlore.dev> <96384.rc479447801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96384#discussion_r479451664
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/katago/default.nix b/pkgs/games/katago/default.nix
> @@ -17,7 +17,8 @@
>  , gpuEnabled ? true
>  , useAVX2 ? false
>  , cudaSupport ? false
> -, useTcmalloc ? true}:
> +, useTcmalloc ? true
> +, bigBoardEnabled ? false}:

Easier done than said.
