From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zigHook: support zig 0.11
Date: Sun, 06 Aug 2023 04:11:19 +0000
Message-ID: <247437.rc1285149542@nixpkgs.nixlore.dev>
In-Reply-To: <247437.patch.77f4150be65b@nixpkgs.nixlore.dev>
References: <247437@nixpkgs.nixlore.dev> <247437.patch.77f4150be65b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247437#discussion_r1285149542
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

Is this passed as one string, not split in whitespaces?
That's strange...
