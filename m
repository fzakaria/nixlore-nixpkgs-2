From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: doc of wait_until_succeeds timeout
Date: Fri, 12 Nov 2021 09:43:29 +0000
Message-ID: <142393.rc748110571@nixpkgs.nixlore.dev>
In-Reply-To: <142393.patch.b7820225b485@nixpkgs.nixlore.dev>
References: <142393@nixpkgs.nixlore.dev> <142393.patch.b7820225b485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142393#discussion_r748110571
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
> @@ -181,7 +181,8 @@ The following methods are available on machine objects:
>  
>  `wait_until_succeeds`
>  
> -:   Repeat a shell command with 1-second intervals until it succeeds.
> +:   Repeat a shell command with 1-second intervals until it succeeds or
> +    timeout is reached, e.g., `wait_until_succeeds( "cmd", timeout=30)`.

IMHO it should be mentioned that the default timeout is 900s.
