From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sysbench: add macOS support
Date: Thu, 18 Aug 2022 15:50:43 +0000
Message-ID: <185750.rc949323945@nixpkgs.nixlore.dev>
In-Reply-To: <185750.patch.b4d75c9288de@nixpkgs.nixlore.dev>
References: <185750@nixpkgs.nixlore.dev> <185750.patch.b4d75c9288de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185750#discussion_r949323945
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/sysbench/default.nix b/pkgs/development/tools/misc/sysbench/default.nix
> @@ -18,10 +27,31 @@ stdenv.mkDerivation rec {
> [...]
>    meta = {
> +    longDescription = ''
> +      sysbench is a scriptable multi-threaded benchmark tool based on LuaJIT.
> +      It is most frequently used for database benchmarks, but can also be used
> +      to create arbitrarily complex workloads that do not involve a database
> +      server.
> +    '';
>      description = "Modular, cross-platform and multi-threaded benchmark tool";

I think it's better to have `description` first and then `longDescription`.
