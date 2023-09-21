From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.onnx-graphsurgeon: init at 0.3.25
Date: Thu, 21 Sep 2023 22:29:30 +0000
Message-ID: <213907.rc1333659042@nixpkgs.nixlore.dev>
In-Reply-To: <213907.patch.fb974b2e87cb@nixpkgs.nixlore.dev>
References: <213907@nixpkgs.nixlore.dev> <213907.patch.fb974b2e87cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213907#discussion_r1333659042
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -18932,6 +18932,12 @@
> [...]
>      }];
>    };
> +  yelite = {
> +    name = "Lite Ye";
> +    email = "yelite958@gmail.com";
> +    github = "yelite";
> +    githubId = 3517225;
> +  };

Could you split this of into a separate commit titled `maintainers: add yelite`, preceeding the `init at` commit
