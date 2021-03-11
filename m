From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: disable flaky test
Date: Thu, 11 Mar 2021 01:07:25 +0000
Message-ID: <115847.rc591992684@nixpkgs.nixlore.dev>
In-Reply-To: <115847.rc591959661@nixpkgs.nixlore.dev>
References: <115847@nixpkgs.nixlore.dev> <115847.rc591959661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115847#discussion_r591992684
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
> @@ -311,6 +311,9 @@ stdenv.mkDerivation {
>      # Tested to fail: 2.18.0
>      disable_test t9902-completion "sourcing the completion script clears cached --options"
>  
> +    # flaky test which does fails when manually building

I also wouldn't have known how to disable single tests.
