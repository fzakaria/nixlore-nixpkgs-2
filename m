From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bottom: 0.7.0 -> 0.7.1, add figsoda as a maintainer
Date: Sat, 07 Jan 2023 17:00:58 +0000
Message-ID: <209343.rc1064024922@nixpkgs.nixlore.dev>
In-Reply-To: <209343.patch.ea13dd111487@nixpkgs.nixlore.dev>
References: <209343@nixpkgs.nixlore.dev> <209343.patch.ea13dd111487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209343#discussion_r1064024922
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/bottom/default.nix b/pkgs/tools/system/bottom/default.nix
> @@ -1,52 +1,47 @@
> [...]
>    nativeBuildInputs = [ installShellFiles ];
>  
>    buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
> -    DiskArbitration
> -    Foundation
> -    IOKit
> -    libiconv
> +    darwin.apple_sdk.frameworks.Foundation

I suppose the Darwin changes were also tested?
