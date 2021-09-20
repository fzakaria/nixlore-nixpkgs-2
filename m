From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update mongodb to 4.4/5.0
Date: Mon, 20 Sep 2021 13:08:36 +0000
Message-ID: <137939.rc712150045@nixpkgs.nixlore.dev>
In-Reply-To: <137939.rc712002241@nixpkgs.nixlore.dev>
References: <137939@nixpkgs.nixlore.dev> <137939.rc712002241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137939#discussion_r712150045
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4714,6 +4714,8 @@ with pkgs;
>  
>    endlessh = callPackage ../servers/endlessh { };
>  
> +  ericw-tools = callPackage ../applications/misc/ericw-tools { };

Let me rebase again to master. Seems like something went wrong.
