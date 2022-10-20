From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-22.05] maintainers: add Scrumplex and minion3665, tomlplusplus: init at 3.2.0, prismlauncher: init at 5.0
Date: Thu, 20 Oct 2022 12:05:00 +0000
Message-ID: <196721.rc1000537497@nixpkgs.nixlore.dev>
In-Reply-To: <196721.patch.f9b1cf5dddc0@nixpkgs.nixlore.dev>
References: <196721@nixpkgs.nixlore.dev> <196721.patch.f9b1cf5dddc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196721#discussion_r1000537497
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -11466,6 +11477,17 @@
> [...]
> +  Scrumplex = {
> +    name = "Sefa Eyeoglu";
> +    email = "contact@scrumplex.net";
> +    matrix = "@Scrumplex:duckhub.io";
> +    github = "Scrumplex";
> +    githubId = 11587657;
> +    keys = [{
> +      longkeyid = "rsa2048/0xC10411294912A422";

FYI you should regenerate a GPG key with more bits some time
