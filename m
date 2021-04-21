From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cagebreak: 1.6.0 -> 1.7.0
Date: Wed, 21 Apr 2021 23:35:01 +0000
Message-ID: <119963.rc617962547@nixpkgs.nixlore.dev>
In-Reply-To: <119963.rc617160189@nixpkgs.nixlore.dev>
References: <119963@nixpkgs.nixlore.dev> <119963.rc617160189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119963#discussion_r617962547
X-GitHub-Login: berbiche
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

I don't have any link. I came to this understanding from discussions in \#nixos on IRC.

Anyhow, the new hashes are only generated when using nix 2.4 tooling IIRC (`nixUnstable`) so it doesn't make sense to move to something that has not been stabilized yet.
