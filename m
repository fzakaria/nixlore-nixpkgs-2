From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-22.05] qalculate-qt: init at 4.2.0
Date: Fri, 09 Sep 2022 12:18:51 +0000
Message-ID: <190381.rc967007002@nixpkgs.nixlore.dev>
In-Reply-To: <190381.patch.ea0056073f58@nixpkgs.nixlore.dev>
References: <190381@nixpkgs.nixlore.dev> <190381.patch.ea0056073f58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190381#discussion_r967007002
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -113,6 +113,16 @@
> [...]
> +  _4825764518 = {
> +    email = "4825764518@purelymail.com";
> +    matrix = "@kenzie:matrix.kenzi.dev";
> +    github = "4825764518";
> +    githubId = 100122841;
> +    name = "Kenzie";
> +    keys = [{
> +      fingerprint = "D292 365E 3C46 A5AA 75EE  B30B 78DB 7EDE 3540 794B";

Missing longkeyid (this is removed in master, but still required in 22.05)
