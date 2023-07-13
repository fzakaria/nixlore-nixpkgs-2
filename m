From: "tomeon" <tomeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby-modules: add `suffix` and `gemType` in pathDerivation
Date: Thu, 13 Jul 2023 14:33:30 +0000
Message-ID: <243281.rc1262653933@nixpkgs.nixlore.dev>
In-Reply-To: <243281.patch.1fa68aa252c6@nixpkgs.nixlore.dev>
References: <243281@nixpkgs.nixlore.dev> <243281.patch.1fa68aa252c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243281#discussion_r1262653933
X-GitHub-Login: tomeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/bundled-common/functions.nix b/pkgs/development/ruby-modules/bundled-common/functions.nix
> @@ -80,6 +80,8 @@ in rec {
>            outputs = [ "out" ];
>            out = res;
>            outputName = "out";
> +          suffix = version;
> +          gemType = "path";

Should I add a comment mentioning the PR/commit that introduced the need for these attributes?
