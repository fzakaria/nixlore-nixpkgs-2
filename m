From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mgit: Init at 0.1.10
Date: Tue, 04 Aug 2020 08:32:16 +0000
Message-ID: <94173.rc464888924@nixpkgs.nixlore.dev>
In-Reply-To: <94173.patch.67f1a39d5fb0@nixpkgs.nixlore.dev>
References: <94173@nixpkgs.nixlore.dev> <94173.patch.67f1a39d5fb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94173#discussion_r464888924
X-GitHub-Login: timstott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4366,6 +4366,12 @@
>      githubId = 15692230;
>      name = "Muhammad Herdiansyah";
>    };
> +  koozz = {
> +    name = "Jan van den Berg";
> +    email = "264371+koozz@users.noreply.github.com";
> +    github = "koozz";
> +    githubId = 264371;

I believe the `githubId` is off by one :grimacing: 
```
curl -s https://api.github.com/users/koozz | jq .id
264372
```
