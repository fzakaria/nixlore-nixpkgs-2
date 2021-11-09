From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pynut2: init at 2.1.2
Date: Tue, 09 Nov 2021 16:07:44 +0000
Message-ID: <145204.rc745771127@nixpkgs.nixlore.dev>
In-Reply-To: <145204.patch.638f8b375cf4@nixpkgs.nixlore.dev>
References: <145204@nixpkgs.nixlore.dev> <145204.patch.638f8b375cf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145204#discussion_r745771127
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6861,6 +6861,12 @@
> [...]
>    };
> +  luker = {
> +    email = "luker@fenrirproject.org";
> +    github = "LucaFulchir";
> +    githubId = 2486026;
> +    name = "Luca Fulchir";
> +  };
>    lumi = {

Please make this into a separate commit:
```
maintainers: add <name>
```
