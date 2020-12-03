From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Convert steam documentation to common mark
Date: Thu, 03 Dec 2020 00:03:10 +0000
Message-ID: <105728.rc534565723@nixpkgs.nixlore.dev>
In-Reply-To: <105728.patch.357f132b945c@nixpkgs.nixlore.dev>
References: <105728@nixpkgs.nixlore.dev> <105728.patch.357f132b945c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105728#discussion_r534565723
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/packages/steam.section.md b/doc/builders/packages/steam.section.md
> @@ -0,0 +1,69 @@
> [...]
> +        }).run
> +```
> +
> +to your configuration, rebuild, and run the game with
> +
> +```
> +steam-run ./foo
> +```

Shouldn't this also be highlighted as a `ShellSession`?
