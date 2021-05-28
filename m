From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Fri, 28 May 2021 13:02:48 +0000
Message-ID: <124435.rc641531420@nixpkgs.nixlore.dev>
In-Reply-To: <124435.rc641517866@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev> <124435.rc641517866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#discussion_r641531420
X-GitHub-Login: pstn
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

`max_request_size` will be set sooner or later as soon as somebody tries to upload a video :joy: . `address` will be touched as soon as somebody tries to use the nixos container system. I like explicitly exposing `trusted_servers` because it's a security critical variable and it should at least be explicitly set in the toml for the sake of transparency.
I have no feelings about dropping or keeping `allow_jaeger`.
