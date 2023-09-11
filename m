From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_testing: 6.5-rc7 -> 6.6-rc1
Date: Mon, 11 Sep 2023 15:15:28 +0000
Message-ID: <254551.rc1321710465@nixpkgs.nixlore.dev>
In-Reply-To: <254551.rc1321696747@nixpkgs.nixlore.dev>
References: <254551@nixpkgs.nixlore.dev> <254551.rc1321696747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254551#discussion_r1321710465
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -271,7 +271,7 @@ let
>          make modules_install $makeFlags "''${makeFlagsArray[@]}" \
>            $installFlags "''${installFlagsArray[@]}"
>          unlink $out/lib/modules/${modDirVersion}/build
> -        unlink $out/lib/modules/${modDirVersion}/source

That does look cleaner, I'll amend the PR in a few minutes.
