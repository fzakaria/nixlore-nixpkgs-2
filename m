From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] androidStudioPackages.beta: 4.0.0.16 -> 4.1.0.14
Date: Tue, 21 Jul 2020 16:41:05 +0000
Message-ID: <93558.rc458238061@nixpkgs.nixlore.dev>
In-Reply-To: <93558.patch.fb7752a59736@nixpkgs.nixlore.dev>
References: <93558@nixpkgs.nixlore.dev> <93558.patch.fb7752a59736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93558#discussion_r458238061
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2928,6 +2928,12 @@
>      githubId = 7047019;
>      name = "Florent Becker";
>    };
> +  galagora = {
> +    email = "lightningstrikeiv@gmail.com";
> +    github = "galagora";
> +    githubId = "45048741";

This (`githubId`) should be an integer instead of a string.

Sorry, I missed that in my first review and CI doesn't seem to verify the types.
Edit: But nice solution for the dev channel in meat.maintainers :)
