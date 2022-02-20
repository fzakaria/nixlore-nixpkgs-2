From: "Forkk" <Forkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] multimc: init
Date: Sun, 20 Feb 2022 19:10:37 +0000
Message-ID: <160960.rc810670789@nixpkgs.nixlore.dev>
In-Reply-To: <160960.rc810596411@nixpkgs.nixlore.dev>
References: <160960@nixpkgs.nixlore.dev> <160960.rc810596411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160960#discussion_r810670789
X-GitHub-Login: Forkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/multimc/icon.svg b/pkgs/games/multimc/icon.svg
> @@ -0,0 +1,353 @@
> +<?xml version="1.0" encoding="UTF-8" standalone="no"?>

I will update the package to download the icon instead of storing it in the repo. As for squashing, last time I contributed to nixpkgs (which was admittedly quite a long time ago), policy was to rebase on master and squash PRs into one commit before merging. Is that not still the case? If not, I will rebase such that the icon is not in the commit history.
