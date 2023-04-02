From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flutter: 3.3.8 -> 3.7.9
Date: Sun, 02 Apr 2023 15:42:33 +0000
Message-ID: <224090.rc1155334039@nixpkgs.nixlore.dev>
In-Reply-To: <224090.patch.798c46dab0a8@nixpkgs.nixlore.dev>
References: <224090@nixpkgs.nixlore.dev> <224090.patch.798c46dab0a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224090#discussion_r1155334039
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5022,6 +5022,11 @@
>      github = "fkautz";
>      githubId = 135706;
>    };
> +  FlafyDev = {

Can you add `name = "Flafy Arazi";`?

Seems as though the CI fails because there is no `name`.
