From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] [Obsoleted] Pantheon: default to mutter 42
Date: Fri, 27 May 2022 00:08:24 +0000
Message-ID: <174279.rc883176580@nixpkgs.nixlore.dev>
In-Reply-To: <174279.rc882027182@nixpkgs.nixlore.dev>
References: <174279@nixpkgs.nixlore.dev> <174279.rc882027182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174279#discussion_r883176580
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/pantheon/desktop/gala/default.nix b/pkgs/desktops/pantheon/desktop/gala/default.nix
> @@ -26,26 +25,19 @@
> [...]
> +  version = "6.3.2";
>  
>    src = fetchFromGitHub {
>      owner = "elementary";
>      repo = pname;
> -    rev = version;
> -    sha256 = "sha256-7RZt6gA3wyp1cxIWBYFK+fYFSZDbjHcwYa2snOmDw1Y=";
> +    rev = "14cdefed9d7638fb608c5fc774d03f13efd6a63f";

So it will be switched to a tag before merging.
