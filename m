From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleepyhead: 1.0.0-beta-git -> 20160426
Date: Fri, 29 Oct 2021 00:52:36 +0000
Message-ID: <143489.rc738865203@nixpkgs.nixlore.dev>
In-Reply-To: <143489.patch.a4565cfff886@nixpkgs.nixlore.dev>
References: <143489@nixpkgs.nixlore.dev> <143489.patch.a4565cfff886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143489#discussion_r738865203
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sleepyhead/default.nix b/pkgs/applications/misc/sleepyhead/default.nix
> @@ -2,14 +2,14 @@
> [...]
> -  version = "1.0.0-beta-git";
> +  version = "20160426";
>  in mkDerivation {
>    inherit name;
>  
>    src = fetchgit {
>      url = "https://gitlab.com/sleepyhead/sleepyhead-code.git";
>      rev = "9e2329d8bca45693231b5e3dae80063717c24578";

rev needs to be updated
