From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.requests-hawk: init at 1.0.1
Date: Sat, 26 Sep 2020 20:10:04 +0000
Message-ID: <98881.rc495491016@nixpkgs.nixlore.dev>
In-Reply-To: <98881.patch.3f66cf39746e@nixpkgs.nixlore.dev>
References: <98881@nixpkgs.nixlore.dev> <98881.patch.3f66cf39746e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98881#discussion_r495491016
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -806,6 +806,12 @@
> [...]
>      name = "Jonathan Glines";
>    };
> +  austinbutler = {
> +    email = "austinabutler@gmail.com";
> +    github = "austinbutler";
> +    githubId = 354741;
> +    name = "Austin Butler";
> +  };

Please make this into a separate commit:
```
maintainers: add <name>
```
