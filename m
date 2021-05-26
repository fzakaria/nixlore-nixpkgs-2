From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Wed, 26 May 2021 15:17:19 +0000
Message-ID: <124435.rc639828974@nixpkgs.nixlore.dev>
In-Reply-To: <124435.patch.2aeea08ccb44@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev> <124435.patch.2aeea08ccb44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#discussion_r639828974
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-conduit.nix b/nixos/modules/services/misc/matrix-conduit.nix
> @@ -0,0 +1,168 @@
> [...]
> +                for all participating users. We are not aware of such a bug today,
> +                but we would like to do more testing.
> +              '';
> +            };
> +            global.allow_jaeger = mkOption {
> +              type = types.bool;
> +              default = false;
> +              description = "Whether jaeger to support monitoring and troubleshooting through jaeger is enabled on this server.";

```suggestion
              description = "Whether support for monitoring and troubleshooting through jaeger is enabled on this server.";
```
