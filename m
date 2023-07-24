From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zigHook: init
Date: Mon, 24 Jul 2023 00:03:04 +0000
Message-ID: <242397.rc1271586389@nixpkgs.nixlore.dev>
In-Reply-To: <242397.rc1271482882@nixpkgs.nixlore.dev>
References: <242397@nixpkgs.nixlore.dev> <242397.rc1271482882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242397#discussion_r1271586389
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/hook.nix b/pkgs/development/compilers/zig/hook.nix
> @@ -0,0 +1,16 @@
> [...]
> +
> +makeSetupHook {
> +  name = "zig-setup-hook";
> +
> +  propagatedBuildInputs = [ zig ];
> +
> +  meta = {
> +    description = "A setup hook for using Zig compiler in Nixpkgs";

I'll keep.
