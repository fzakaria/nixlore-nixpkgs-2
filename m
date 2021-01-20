From: "spease" <spease@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] halide: Enable on platforms.all
Date: Wed, 20 Jan 2021 09:37:24 +0000
Message-ID: <110106.c763472054@nixpkgs.nixlore.dev>
In-Reply-To: <110106@nixpkgs.nixlore.dev>
References: <110106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110106#issuecomment-763472054
X-GitHub-Login: spease
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think 10.0 is old enough it wouldn’t support m1 macs, and iOS probably
isn’t supported as a host architecture.

On Wed, Jan 20, 2021 at 01:08 Sandro <notifications@github.com> wrote:

> *@SuperSandro2000* commented on this pull request.
> ------------------------------
>
> In pkgs/development/compilers/halide/default.nix
> <https://github.com/NixOS/nixpkgs/pull/110106#discussion_r560795911>:
>
> > @@ -49,7 +49,7 @@ llvmPackages.stdenv.mkDerivation rec {
>      description = "C++ based language for image processing and computational photography";
>      homepage = "https://halide-lang.org";
>      license = licenses.mit;
> -    platforms = [ "i686-linux" "x86_64-linux" "aarch64-linux" ];
> +    platforms = [ "i686-linux" "x86_64-linux" "aarch64-linux" "x86_64-darwin" ];
>
> We could probably just set platforms to all, right?
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/110106#pullrequestreview-572008418>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAVRX5HHIQGTHW434FT7JADS22MP3ANCNFSM4WKJ4A2A>
> .
>
--
- Steven
