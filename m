From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Convert steam documentation to common mark
Date: Thu, 03 Dec 2020 00:00:51 +0000
Message-ID: <105728.rc534564897@nixpkgs.nixlore.dev>
In-Reply-To: <105728.patch.357f132b945c@nixpkgs.nixlore.dev>
References: <105728@nixpkgs.nixlore.dev> <105728.patch.357f132b945c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105728#discussion_r534564897
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/packages/steam.section.md b/doc/builders/packages/steam.section.md
> @@ -0,0 +1,69 @@
> [...]
> +  ```
> +
> +## steam-run {#sec-steam-run}
> +
> +The FHS-compatible chroot used for steam can also be used to run other linux games that expect a FHS environment. To do it, add
> +
> +```nix
> +pkgs.(steam.override {

misplaced parenthesis here
