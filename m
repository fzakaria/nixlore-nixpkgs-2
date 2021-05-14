From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gi-docgen:_2021.2_=E2=86=92_2021.5?=
Date: Fri, 14 May 2021 10:21:46 +0000
Message-ID: <122919.rc632433237@nixpkgs.nixlore.dev>
In-Reply-To: <122919.patch.dc0f2efd2a8b@nixpkgs.nixlore.dev>
References: <122919@nixpkgs.nixlore.dev> <122919.patch.dc0f2efd2a8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122919#discussion_r632433237
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/documentation/gi-docgen/default.nix b/pkgs/development/tools/documentation/gi-docgen/default.nix
> @@ -1,75 +1,24 @@
> [...]
> +  version = "2021.5";
>  
>    format = "other";
>  
>    src = fetchFromGitLab {
>      domain = "gitlab.gnome.org";
> -    owner = "ebassi";
> +    owner = "GNOME";

What is the reason for changing to ebassi's repo? Doesn't he make merge requests to the main GNOME repo?
