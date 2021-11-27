From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: minor improvements to implement worker-support
Date: Sat, 27 Nov 2021 18:11:48 +0000
Message-ID: <140979.rc757806319@nixpkgs.nixlore.dev>
In-Reply-To: <140979.patch.b44e0ef9ce7c@nixpkgs.nixlore.dev>
References: <140979@nixpkgs.nixlore.dev> <140979.patch.b44e0ef9ce7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140979#discussion_r757806319
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/0002-Expose-generic-worker-as-binary-under-NixOS.patch b/pkgs/servers/matrix-synapse/0002-Expose-generic-worker-as-binary-under-NixOS.patch
> @@ -0,0 +1,43 @@
> +From 3089758015c64cc1e6788793c4fe40a0e1783457 Mon Sep 17 00:00:00 2001
> +From: Maximilian Bosch <maximilian@mbosch.me>
> +Date: Tue, 5 Oct 2021 22:33:12 +0200
> +Subject: [PATCH 2/2] Expose generic worker as binary under NixOS

Is there a reason we haven't upstreamed this? That looks like something that wouldn't hurt upstream at all.
