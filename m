From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube3d: 5.4.4 -> 5.4.8
Date: Fri, 17 Mar 2023 12:13:15 +0000
Message-ID: <219825.rc1140155123@nixpkgs.nixlore.dev>
In-Reply-To: <219825.rc1140098946@nixpkgs.nixlore.dev>
References: <219825@nixpkgs.nixlore.dev> <219825.rc1140098946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219825#discussion_r1140155123
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kube3d/default.nix b/pkgs/applications/networking/cluster/kube3d/default.nix
> @@ -2,7 +2,7 @@
>  , buildGoModule
>  , fetchFromGitHub
>  , installShellFiles
> -, k3sVersion ? null
> +, k3sVersion ? "1.25.6-k3s1"

Update script is not required to proceed with review. Just desirable.
But the comment pointing to source of information is required.
