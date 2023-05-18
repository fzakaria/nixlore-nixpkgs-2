From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tremotesf: init at 2.4.0
Date: Thu, 18 May 2023 08:48:50 +0000
Message-ID: <232488.rc1197568704@nixpkgs.nixlore.dev>
In-Reply-To: <232488.patch.cdf7f08fb402@nixpkgs.nixlore.dev>
References: <232488@nixpkgs.nixlore.dev> <232488.patch.cdf7f08fb402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232488#discussion_r1197568704
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -14689,6 +14689,12 @@
> [...]
>      name = "Xia Bin";
>    };
> +  sochotnicky = {
> +    email = "stanislav+github@ochotnicky.com";
> +    github = "sochotnicky";
> +    githubId = 55726;
> +    name = "Stanislav Ochotnický";
> +  };

This should be it's own commit before the tremotesf: init and called `maintainers: add sochotnicky`
