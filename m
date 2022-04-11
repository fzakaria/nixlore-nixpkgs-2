From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cubicsdr: 0.2.5 -> 0.2.7
Date: Mon, 11 Apr 2022 18:32:01 +0000
Message-ID: <164718.rc847622374@nixpkgs.nixlore.dev>
In-Reply-To: <164718.patch.f8f803a0911b@nixpkgs.nixlore.dev>
References: <164718@nixpkgs.nixlore.dev> <164718.patch.f8f803a0911b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164718#discussion_r847622374
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/cubicsdr/default.nix b/pkgs/applications/radio/cubicsdr/default.nix
> @@ -3,32 +3,15 @@
> [...]
>      owner = "cjcliffe";
>      repo = "CubicSDR";
>      rev = version;
> -    sha256 = "1ihbn18bzdcdvwpa4hnb55ns38bj4b8xy53hkmra809f9qpbcjhn";
> +    sha256 = "0cyv1vk97x4i3h3hhh7dx8mv6d1ad0fypdbx5fl26bz661sr8j2n";
>    };
>  
> -  # Allow cubicsdr 0.2.5 to build with wxGTK 3.1.3

`fetchpatch` is now unused and can be removed from the inputs.
otherwise, lgtm. 73.
