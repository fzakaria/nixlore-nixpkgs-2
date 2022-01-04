From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Networkd containers
Date: Tue, 04 Jan 2022 20:30:35 +0000
Message-ID: <140669.rc778368696@nixpkgs.nixlore.dev>
In-Reply-To: <140669.rc778366443@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev> <140669.rc778366443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669#discussion_r778368696
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/jobset.nix b/jobset.nix
> @@ -0,0 +1,16 @@
> +{ nixpkgs }:

This is just a temporary thing to be deleted before it's merged. I'm using this file to have a CI for the four VM tests on my personal Hydra (see https://hydra.ist.nicht-so.sexy/jobset/nixpkgs/networkd-containers).

EDIT: adding a FIXME here to make sure we don't forget that. Will appear the next time I push things :)
