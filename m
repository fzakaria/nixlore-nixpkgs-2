From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kile-wl: unstable-2021-04-22 -> unstable-2021-06-01
Date: Sat, 05 Jun 2021 14:26:15 +0000
Message-ID: <125196.rc645997047@nixpkgs.nixlore.dev>
In-Reply-To: <125196.rc645427785@nixpkgs.nixlore.dev>
References: <125196@nixpkgs.nixlore.dev> <125196.rc645427785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125196#discussion_r645997047
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kile-wl/default.nix b/pkgs/applications/misc/kile-wl/default.nix
> @@ -1,20 +1,31 @@
> [...]
> -    rev = "b97b9f1e5b33862b33918efaf23fd1c0c5d7058a";
> -    sha256 = "sha256-97qJd3o8nJt8IX5tyGWtAmJsIv5Gcw1xoBFwxAqk7I8=";
> +    rev = "5d8dcbdb908e1f8bdc37a731c6e1c5d8c2ace3ba";
> +    sha256 = "sha256-f3S91Ui6SKcbkmlHqqjlx4M/Te+2no75W3eAVKd769s=";
> +  };
> +
> +  passthru.updateScript = unstableGitUpdater {
> +    url = "https://gitlab.com/snakedye/kile.git";

nix-update can do that. Not sure about this anymore to be honest.
