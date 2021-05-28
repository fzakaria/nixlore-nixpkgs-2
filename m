From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Fri, 28 May 2021 13:12:05 +0000
Message-ID: <124435.rc641537711@nixpkgs.nixlore.dev>
In-Reply-To: <124435.rc641517866@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev> <124435.rc641517866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#discussion_r641537711
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-conduit.nix b/nixos/modules/services/misc/matrix-conduit.nix
> @@ -0,0 +1,233 @@
> [...]
> +                You should not join Matrix rooms without asking the admins first.
> +                We do not know whether Conduit is safe for general use yet, so you
> +                should assume there is some chance that it breaks rooms permanently
> +                for all participating users. We are not aware of such a bug today,
> +                but we would like to do more testing.
> +              '';
> +            };
> +            global.allow_jaeger = mkOption {

I don't think most endusers hosting conduit will actually do tracing, so I think we can safely drop it.
