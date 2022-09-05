From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buf: Patch out flakey test
Date: Mon, 05 Sep 2022 11:27:33 +0000
Message-ID: <189288.rc962800012@nixpkgs.nixlore.dev>
In-Reply-To: <189288.rc960813245@nixpkgs.nixlore.dev>
References: <189288@nixpkgs.nixlore.dev> <189288.rc960813245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189288#discussion_r962800012
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/buf/default.nix b/pkgs/development/tools/buf/default.nix
> @@ -26,6 +26,8 @@ buildGoModule rec {
>      ./skip_test_requiring_network.patch
>      # Skip TestWorkspaceGit which requires .git and commits.
>      ./skip_test_requiring_dotgit.patch
> +    # Skips the invalid_upstream test as it is flakey.

Done
