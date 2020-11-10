From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.kaggle: 1.5.6 -> 1.5.9
Date: Tue, 10 Nov 2020 07:20:12 +0000
Message-ID: <103204.rc520340461@nixpkgs.nixlore.dev>
In-Reply-To: <103204.patch.6830e12d0aa8@nixpkgs.nixlore.dev>
References: <103204@nixpkgs.nixlore.dev> <103204.patch.6830e12d0aa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103204#discussion_r520340461
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3341,6 +3341,12 @@
> [...]
>    };
> +  guillaumecherel = {
> +    email = "guillaume.cherel@cosimus.com";
> +    github = "guillaumecherel";
> +    githubId = 6168820;
> +    name = "Guillaume Chérel";
> +  };
>    guillaumekoenig = {

Please make this into a separate commit:
```
maintainers: add <name>
```
