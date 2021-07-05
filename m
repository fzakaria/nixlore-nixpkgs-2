From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Mon, 05 Jul 2021 00:36:48 +0000
Message-ID: <119719.rc663579555@nixpkgs.nixlore.dev>
In-Reply-To: <119719.r698711495@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.r698711495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r663579555
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/seafile-server/recent-libevhtp.patch b/pkgs/servers/seafile-server/recent-libevhtp.patch
> @@ -0,0 +1,150 @@
> +From 8c3ee18d3eaf3e8a00dce677386dfae649ea309e Mon Sep 17 00:00:00 2001

As this patch set unfortunately caused tests to fail and we're going with the ancient libevhtp revision instead, this file can be dropped.
