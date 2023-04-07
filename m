From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa_23: 23.0.1 -> 23.0.2
Date: Fri, 07 Apr 2023 18:17:40 +0000
Message-ID: <225192.rc1160876768@nixpkgs.nixlore.dev>
In-Reply-To: <225192.patch.8f38c4a16806@nixpkgs.nixlore.dev>
References: <225192@nixpkgs.nixlore.dev> <225192.patch.8f38c4a16806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225192#discussion_r1160876768
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22520,13 +22520,13 @@ with pkgs;
>      inherit (darwin.apple_sdk_11_0.frameworks) OpenGL;
>      inherit (darwin.apple_sdk_11_0.libs) Xplugin;
>    };
> -  mesa_23_0_1 = darwin.apple_sdk_11_0.callPackage ../development/libraries/mesa/23.0.1.nix {
> +  mesa_23_0_2 = darwin.apple_sdk_11_0.callPackage ../development/libraries/mesa/23.0.2.nix {

I'd personally keep two or so versions for each major version (_22, _23) in case there are regressions but it's not too important.
