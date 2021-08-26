From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soupault: init at 3.1.0
Date: Thu, 26 Aug 2021 06:43:02 +0000
Message-ID: <134306.rc696336374@nixpkgs.nixlore.dev>
In-Reply-To: <134306.rc696257446@nixpkgs.nixlore.dev>
References: <134306@nixpkgs.nixlore.dev> <134306.rc696257446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134306#discussion_r696336374
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4493,6 +4493,8 @@ with pkgs;
>  
>    sonobuoy = callPackage ../applications/networking/cluster/sonobuoy { };
>  
> +  soupault = callPackage ../tools/typesetting/soupault { };

I just double-checked and explicitly indented with 2 spaces, and

```console
$ git status                                                                                                                                                                                                      
On branch soupault-init
nothing to commit, working tree clean
```

We should be good.
