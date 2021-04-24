From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add NixOS/Security as a reviewer for .github/workflows
Date: Sat, 24 Apr 2021 22:16:32 +0000
Message-ID: <120551.rc619716541@nixpkgs.nixlore.dev>
In-Reply-To: <120551.patch.d6ed686eb2c1@nixpkgs.nixlore.dev>
References: <120551@nixpkgs.nixlore.dev> <120551.patch.d6ed686eb2c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120551#discussion_r619716541
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
> @@ -11,7 +11,7 @@
>  /.github/CODEOWNERS @edolstra
>  
>  # GitHub actions
> -/.github/workflows @Mic92 @zowoq
> +/.github/workflows @NixOS/Security @Mic92 @zowoq

@NixOS/Security doesn't seem to exist?

Also, listing a team here is a no op unless that team has commit access.

https://docs.github.com/en/github/creating-cloning-and-archiving-repositories/about-code-owners

> The people you choose as code owners must have write permissions for the repository. When the code owner is a team, that team must have write permissions, even if all the individual members of the team already have write permissions directly, through organization membership, or through another team membership.
