From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autoPatchelfHook: fix bug introduced by #101142
Date: Sun, 10 Jan 2021 08:23:30 +0000
Message-ID: <106830.rc554530628@nixpkgs.nixlore.dev>
In-Reply-To: <106830.rc553995143@nixpkgs.nixlore.dev>
References: <106830@nixpkgs.nixlore.dev> <106830.rc553995143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106830#discussion_r554530628
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.sh b/pkgs/build-support/setup-hooks/auto-patchelf.sh
> @@ -1,3 +1,5 @@
> +#!/usr/bin/env bash
> +

I added this to make shellcheck happy.
