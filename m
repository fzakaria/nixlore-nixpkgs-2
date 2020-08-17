From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hercules-ci-agent: init
Date: Mon, 17 Aug 2020 04:13:41 +0000
Message-ID: <94804.rc471222603@nixpkgs.nixlore.dev>
In-Reply-To: <94804.rc466597646@nixpkgs.nixlore.dev>
References: <94804@nixpkgs.nixlore.dev> <94804.rc466597646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94804#discussion_r471222603
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/hercules-ci-agent/common.nix b/nixos/modules/services/continuous-integration/hercules-ci-agent/common.nix
> @@ -0,0 +1,211 @@
> [...]
> +        If you set this to false, please keep up with the change log.
> +      '';
> +    };
> +    baseDirectory = mkOption {
> +      type = types.path;
> +      default = "/var/lib/hercules-ci-agent";
> +      description = "State directory (secrets, work directory, etc) for agent";
> +    };

Relevant issue: https://github.com/hercules-ci/hercules-ci-agent/issues/239
For now I don't see a reason to use `StateDirectory`.
