From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorflow: Fix numpy==1.20 support
Date: Tue, 13 Jul 2021 06:00:51 +0000
Message-ID: <130022.rc668450400@nixpkgs.nixlore.dev>
In-Reply-To: <130022.patch.5bb3c44bb5f8@nixpkgs.nixlore.dev>
References: <130022@nixpkgs.nixlore.dev> <130022.patch.5bb3c44bb5f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130022#discussion_r668450400
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1228,6 +1228,12 @@
> [...]
>      name = "Daniel Bergey";
>    };
> +  bergkvist = {
> +    email = "tobias@bergkv.ist";
> +    github = "bergkvist";
> +    githubId = 410028;
> +    name = "Tobias Bergkvist";
> +  };

Please make this into a separate commit:

```
maintainers: add bergkvist
```
