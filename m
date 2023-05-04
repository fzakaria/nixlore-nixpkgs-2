From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwaku: init at 0.16.0
Date: Thu, 04 May 2023 12:06:30 +0000
Message-ID: <193679.rc1184923917@nixpkgs.nixlore.dev>
In-Reply-To: <193679.rc1153356895@nixpkgs.nixlore.dev>
References: <193679@nixpkgs.nixlore.dev> <193679.rc1153356895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193679#discussion_r1184923917
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/nwaku/default.nix b/pkgs/tools/security/nwaku/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +  # Options: wakunode1, wakunode2, wakubridge
> +  makeTargets ? [ "wakunode2" ],
> +  # WARNING: CPU optmizations that make binary not portable.
> +  nativeBuild ? false
> +}:
> +
> +assert nim.version == "1.6.12";
> +

Yes. Status as a company has probably the most Nim developers, including Nim compiler contributors, among its staff than any other organization, and yes, the use of specific Nim compiler versions is required to avoid very weird issues.

I'll get to locking it up later this week.
