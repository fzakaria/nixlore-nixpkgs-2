From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ginkgo: 1.15.0 -> 1.15.1
Date: Mon, 08 Mar 2021 14:49:52 +0000
Message-ID: <115392.rc589477954@nixpkgs.nixlore.dev>
In-Reply-To: <115392.rc589418735@nixpkgs.nixlore.dev>
References: <115392@nixpkgs.nixlore.dev> <115392.rc589418735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115392#discussion_r589477954
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ginkgo/default.nix b/pkgs/development/tools/ginkgo/default.nix
> @@ -2,15 +2,15 @@
> [...]
>      repo = "ginkgo";
>      rev = "v${version}";
> -    sha256 = "sha256-NvScoKnLr0herVrjEnij45yN0MxC/MoRJJHcy59rOuA=";
> +    sha256 = "sha256-w2eP8mDGHHZGYQUU7lOe7gp3tdr9VO/NP5fFBWOWt/A=";
>    };
> -  vendorSha256 = "sha256-xBa2n2BV+aXPCZ3G+rFIqHtjcXfs1rDjKbmRzjaDSb8=";
> +  vendorSha256 = "sha256-fB9/cf2VOMXWLHnnHJZDmOutIUvPleWBGCirJrypCts=";
>    doCheck = false;

Unfortunately not, the tests rely on `$GOROOT` to be set.
