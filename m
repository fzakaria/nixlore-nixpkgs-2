From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pwntools: add bash completions
Date: Thu, 06 May 2021 15:40:23 +0000
Message-ID: <121907.rc627535214@nixpkgs.nixlore.dev>
In-Reply-To: <121907.patch.65a5b34b5825@nixpkgs.nixlore.dev>
References: <121907@nixpkgs.nixlore.dev> <121907.patch.65a5b34b5825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121907#discussion_r627535214
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pwntools/default.nix b/pkgs/development/python-modules/pwntools/default.nix
> @@ -2,9 +2,7 @@
>  , buildPythonPackage
>  , debugger
>  , fetchPypi
> -, isPy3k
>  , Mako
> -, makeWrapper

Mmmh, I tried and it works, but I do not understand why...
I thought you needed to have `makeWrapper` passed to the `nativeBuildInputs` to be able to use it in `postFixup`...
