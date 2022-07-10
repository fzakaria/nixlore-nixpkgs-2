From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-22.05] bun: init at 0.1.1
Date: Sun, 10 Jul 2022 04:54:12 +0000
Message-ID: <180900.rc917339283@nixpkgs.nixlore.dev>
In-Reply-To: <180900.patch.72b793cad79a@nixpkgs.nixlore.dev>
References: <180900@nixpkgs.nixlore.dev> <180900.patch.72b793cad79a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180900#discussion_r917339283
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2742,6 +2742,15 @@
> [...]
>    };
> +  DAlperin = {
> +    email = "git@dov.dev";
> +    github = "DAlperin";
> +    githubId = 16063713;
> +    name = "Dov Alperin";
> +    keys = [{
> +      fingerprint = "4EED 5096 B925 86FA 1101  6673 7F2C 07B9 1B52 BB61";

Hmmm... ofborg says this is also missing a longkeyid, as https://github.com/NixOS/nixpkgs/commit/c8cebff38b598a84466c387f694133585bba1a85 is also not part of 22.05
