From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ms-python.python: fix #139813 and #137314 (lttng-ust and libstdc++ errors)
Date: Tue, 12 Oct 2021 19:17:45 +0000
Message-ID: <140564.rc727422600@nixpkgs.nixlore.dev>
In-Reply-To: <140564@nixpkgs.nixlore.dev>
References: <140564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140564#discussion_r727422600
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14507,6 +14507,16 @@ with pkgs;
>  
>    lttng-ust = callPackage ../development/tools/misc/lttng-ust { };
>  
> +  lttng-ust-2-10 = (lttng-ust.override {

Maybe we should move all changes from this file into vscode-extensions or in the python extension.
