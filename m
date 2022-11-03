From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonup-qt: init at 2.7.4
Date: Thu, 03 Nov 2022 04:20:32 +0000
Message-ID: <199294.rc1012482379@nixpkgs.nixlore.dev>
In-Reply-To: <199294.rc1012478366@nixpkgs.nixlore.dev>
References: <199294@nixpkgs.nixlore.dev> <199294.rc1012478366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199294#discussion_r1012482379
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30637,6 +30637,8 @@ with pkgs;
>    prevo-data = callPackage ../applications/misc/prevo/data.nix { };
>    prevo-tools = callPackage ../applications/misc/prevo/tools.nix { };
>  
> +  protonup-qt = callPackage ../applications/misc/protonup-qt { };

Good question, that would make sense. I'll do some research.
