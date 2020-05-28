From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add bitbox02
Date: Thu, 28 May 2020 22:03:00 +0000
Message-ID: <89119.rc432149414@nixpkgs.nixlore.dev>
In-Reply-To: <89119.patch.43732aac87da@nixpkgs.nixlore.dev>
References: <89119@nixpkgs.nixlore.dev> <89119.patch.43732aac87da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89119#discussion_r432149414
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6428,6 +6428,12 @@
> [...]
>      name = "Reuben D'Netto";
>    };
> +  reardencode = {
> +    email = "freedom@reardencode.com";
> +    github = "reardencode";
> +    githubId = 730881;
> +    name = "Brandon Black";
> +  };

Please make this into a separate commit:
```
maintainers: add <name>
```
