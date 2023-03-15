From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/matrix-synapse: Allow passing extras, discover extras from config
Date: Wed, 15 Mar 2023 16:30:03 +0000
Message-ID: <221318.rc1137406052@nixpkgs.nixlore.dev>
In-Reply-To: <221318@nixpkgs.nixlore.dev>
References: <221318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221318#discussion_r1137406052
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -157,6 +157,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - conntrack helper autodetection has been removed from kernels 6.0 and up upstream, and an assertion was added to ensure things don't silently stop working. Migrate your configuration to assign helpers explicitly or use an older LTS kernel branch as a temporary workaround.
>  
> +- The `matrix-synapse` has stopped providing the `enableSystemd` and `enableRedis` arguments. All extras can now instead be configured from [`services.matrix-synapse.extras`](#opt-services.matrix-synapse.extras), though most of them will automatically be discovered and installed.

```suggestion
- The `matrix-synapse` package has stopped providing the `enableSystemd` and `enableRedis` arguments. All extras can now instead be configured from [`services.matrix-synapse.extras`](#opt-services.matrix-synapse.extras), though most of them will automatically be discovered and installed.
```
