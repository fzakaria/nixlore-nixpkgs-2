From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperwork: 2.1.1 -> 2.1.2
Date: Sun, 12 Feb 2023 13:49:13 +0000
Message-ID: <215982.rc1103806727@nixpkgs.nixlore.dev>
In-Reply-To: <215982.patch.9466cb1ca959@nixpkgs.nixlore.dev>
References: <215982@nixpkgs.nixlore.dev> <215982.patch.9466cb1ca959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215982#discussion_r1103806727
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperwork/paperwork-shell.nix b/pkgs/applications/office/paperwork/paperwork-shell.nix
> @@ -39,6 +40,7 @@ buildPythonPackage rec {
>    ];
>  
>    nativeCheckInputs = [
> +    shared-mime-info

Is this needed as part of the update or did you add it simply because it might be useful?
