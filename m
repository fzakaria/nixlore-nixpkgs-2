From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: allow using as shebang on darwin (`#!/... --script`)
Date: Mon, 04 Sep 2023 05:23:34 +0000
Message-ID: <253227.rc1314448848@nixpkgs.nixlore.dev>
In-Reply-To: <253227.patch.300fa2f8f260@nixpkgs.nixlore.dev>
References: <253227@nixpkgs.nixlore.dev> <253227.patch.300fa2f8f260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253227#discussion_r1314448848
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/emacs/wrapper.nix b/pkgs/build-support/emacs/wrapper.nix
> @@ -50,7 +50,7 @@ runCommand
>    (lib.appendToName "with-packages" emacs).name
>    {
>      inherit emacs explicitRequires;
> -    nativeBuildInputs = [ emacs lndir makeWrapper ];

N.B.: `makeWrapper` was already unused.
