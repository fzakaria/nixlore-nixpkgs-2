From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] convco: init at 0.3.2
Date: Thu, 21 Jan 2021 18:40:40 +0000
Message-ID: <110375.rc562112623@nixpkgs.nixlore.dev>
In-Reply-To: <110375.patch.67c61e708afe@nixpkgs.nixlore.dev>
References: <110375@nixpkgs.nixlore.dev> <110375.patch.67c61e708afe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110375#discussion_r562112623
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3699,6 +3699,12 @@
>      githubId = 362833;
>      name = "Hongchang Wu";
>    };
> +  hoverbear = {
> +    email = "operator+nix@hoverbear.org";
> +    github = "hoverbear";
> +    githubId = "130903";

```suggestion
    githubId = 130903;
```

Please put this into a separate commit with the message ``maintainers: add hoverbear``.
