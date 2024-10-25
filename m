From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release: add curl tests as a blocker
Date: Fri, 25 Oct 2024 16:16:08 +0000
Message-ID: <185696.rc1816991796@nixpkgs.nixlore.dev>
In-Reply-To: <185696.patch.954785ac44ee@nixpkgs.nixlore.dev>
References: <185696@nixpkgs.nixlore.dev> <185696.patch.954785ac44ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185696#discussion_r1816991796
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
> @@ -98,6 +98,7 @@ let
>                jobs.pkgs-lib-tests
>                jobs.stdenv.x86_64-linux
>                jobs.cargo.x86_64-linux
> +              jobs.curl.x86_64-linux.tests.withCheck

Why only x86_64-linux? Shouldn't this cover every platform or at the very least, all the platforms everyone depends on (being `(aarch64|x86_64)-(linux|darwin)`)?
