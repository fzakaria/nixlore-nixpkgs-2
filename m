From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zigHook: support zig 0.11
Date: Sun, 06 Aug 2023 16:03:06 +0000
Message-ID: <247437.rc1285236633@nixpkgs.nixlore.dev>
In-Reply-To: <247437.rc1285149542@nixpkgs.nixlore.dev>
References: <247437@nixpkgs.nixlore.dev> <247437.rc1285149542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247437#discussion_r1285236633
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/hook.nix b/pkgs/development/compilers/zig/hook.nix
> @@ -8,6 +8,14 @@ makeSetupHook {
>  
>    propagatedBuildInputs = [ zig ];
>  
> +  substitutions = {
> +    zig_default_flags =

This is because when I created such arrays the whitespaces were `\`-quoted, generating some nasty bugs.
