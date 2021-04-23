From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cagebreak: 1.6.0 -> 1.7.0
Date: Fri, 23 Apr 2021 23:07:52 +0000
Message-ID: <119963.rc619535478@nixpkgs.nixlore.dev>
In-Reply-To: <119963.rc617160189@nixpkgs.nixlore.dev>
References: <119963@nixpkgs.nixlore.dev> <119963.rc617160189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119963#discussion_r619535478
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/cagebreak/default.nix b/pkgs/applications/window-managers/cagebreak/default.nix
> @@ -3,25 +3,29 @@
> [...]
> +  version = "1.7.0";
>  
>    src = fetchFromGitHub {
>      owner = "project-repo";
>      repo = "cagebreak";
>      rev = version;
> -    hash = "sha256-F7fqDVbJS6pVgmj6C1/l9PAaz5yzcYpaq6oc6a6v/Qk=";
> +    sha256 = "10ps59dbvxalkdy0rs67k4dgkhy16xspdwpxl551dcxrgcj2740y";

Right now it does not matter which hash you are using. Just use the one that your nix-daemon provides.

> Anyhow, the new hashes are only generated when using nix 2.4 tooling IIRC (nixUnstable) so it doesn't make sense to move to something that has not been stabilized yet.


If you are using a newer nix-daemon then you would need to convert it every time which is tedious and not required.
