From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add "check cherry-picks" github action
Date: Tue, 10 May 2022 18:50:46 +0000
Message-ID: <172098.rc869580069@nixpkgs.nixlore.dev>
In-Reply-To: <172098.rc868769239@nixpkgs.nixlore.dev>
References: <172098@nixpkgs.nixlore.dev> <172098.rc868769239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172098#discussion_r869580069
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-cherry-pick.yml b/.github/workflows/check-cherry-pick.yml
> @@ -0,0 +1,76 @@
> +name: "Check cherry-picks"
> +on:
> +  pull_request_target:

_Possibly_, though then I considered whether we'd *ever* want someone referencing something that isn't in master or staging, and then thought there may be cases when someone cherry-picks something from staging to master if we decide to fast-track it.

Arguable.
