From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feeds: Rename to gnome-feeds
Date: Sat, 10 Apr 2021 18:34:45 +0000
Message-ID: <119067.rc611078393@nixpkgs.nixlore.dev>
In-Reply-To: <119067.patch.72341ac04e42@nixpkgs.nixlore.dev>
References: <119067@nixpkgs.nixlore.dev> <119067.patch.72341ac04e42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119067#discussion_r611078393
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/gnome-feeds/default.nix b/pkgs/applications/networking/feedreaders/gnome-feeds/default.nix
> @@ -17,14 +17,15 @@
> [...]
> +  pname = "gfeeds";
>    version = "0.16.1";
>  
>    src = fetchFromGitLab {
>      domain = "gitlab.gnome.org";
>      owner = "World";
> -    repo = "gfeeds";
> +    repo = pname;

No need to change this. And I think we shouldn't cause the repo could be called anything, its name doesn't change if `pname` does.
