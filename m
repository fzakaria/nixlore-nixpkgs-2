From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zigHook: init
Date: Sun, 23 Jul 2023 17:17:07 +0000
Message-ID: <242397.rc1271482882@nixpkgs.nixlore.dev>
In-Reply-To: <242397.patch.f5020b57c0a2@nixpkgs.nixlore.dev>
References: <242397@nixpkgs.nixlore.dev> <242397.patch.f5020b57c0a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242397#discussion_r1271482882
X-GitHub-Login: erikarvstedt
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

```suggestion
    description = "A setup hook for using the Zig compiler in Nixpkgs";
```
