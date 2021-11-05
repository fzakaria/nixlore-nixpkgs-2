From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picom-next: init at unstable-2021-10-31
Date: Fri, 05 Nov 2021 03:37:26 +0000
Message-ID: <144696.rc743370614@nixpkgs.nixlore.dev>
In-Reply-To: <144696.patch.d9f354156967@nixpkgs.nixlore.dev>
References: <144696@nixpkgs.nixlore.dev> <144696.patch.d9f354156967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144696#discussion_r743370614
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4201,6 +4201,12 @@
>      githubId = 1713676;
>      name = "Luis G. Torres";
>    };
> +  GKasparov = {
> +    email = "mizozahr@gmail.com";
> +    github = "GKasparov";
> +    githubId = 60962839;

Checks:

```
$ curl -Ssq https://api.github.com/users/GKasparov | jq -r .id
60962839
```
