From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zigHook: support zig 0.11
Date: Sun, 06 Aug 2023 14:23:01 +0000
Message-ID: <247437.rc1285225789@nixpkgs.nixlore.dev>
In-Reply-To: <247437.rc1285149542@nixpkgs.nixlore.dev>
References: <247437@nixpkgs.nixlore.dev> <247437.rc1285149542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247437#discussion_r1285225789
X-GitHub-Login: figsoda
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

this is just plain text substitution with `substituteAll`
