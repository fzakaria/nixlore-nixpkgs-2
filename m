From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: add haruki7049
Date: Sun, 08 Oct 2023 21:28:14 +0000
Message-ID: <259839.rc1349779523@nixpkgs.nixlore.dev>
In-Reply-To: <259839.patch.7064a5489fb8@nixpkgs.nixlore.dev>
References: <259839@nixpkgs.nixlore.dev> <259839.patch.7064a5489fb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259839#discussion_r1349779523
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6795,6 +6795,10 @@
>      githubId = 33523827;
>      name = "Harrison Thorne";
>    };
> +  haruki7049 = {
> +    email = "tontonkirikiri@gmail.com";
> +    github = "";

The `github` attribute is missing your github handle. If `github` is specified, `githubId` must be too.
