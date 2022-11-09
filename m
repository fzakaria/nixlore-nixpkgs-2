From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cjdns: hot-fix after python39->python310
Date: Wed, 09 Nov 2022 17:01:31 +0000
Message-ID: <194194.rc1018198522@nixpkgs.nixlore.dev>
In-Reply-To: <194194.rc985845137@nixpkgs.nixlore.dev>
References: <194194@nixpkgs.nixlore.dev> <194194.rc985845137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194194#discussion_r1018198522
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5125,8 +5125,9 @@ with pkgs;
>  
>    cilium-cli = callPackage ../applications/networking/cluster/cilium { };
>  
> -  cjdns = callPackage ../tools/networking/cjdns { };
> -  cjdns-tools = callPackage ../tools/admin/cjdns-tools { };

Sorry, somehow I didn't get a notification from github
