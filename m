From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/buildkite-agents: simplify service definition
Date: Thu, 15 Jun 2023 22:48:40 +0000
Message-ID: <236778.rc1231605526@nixpkgs.nixlore.dev>
In-Reply-To: <236778.patch.75f419f222d5@nixpkgs.nixlore.dev>
References: <236778@nixpkgs.nixlore.dev> <236778.patch.75f419f222d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236778#discussion_r1231605526
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/buildkite-agents.nix b/nixos/modules/services/continuous-integration/buildkite-agents.nix
> @@ -227,6 +232,6 @@ in
>    }]);
>  
>    imports = [
> -    (mkRemovedOptionModule [ "services" "buildkite-agent"] "services.buildkite-agent has been upgraded from version 2 to version 3 and moved to an attribute set at services.buildkite-agents. Please consult the 20.03 release notes for more information.")
> +    (mkRemovedOptionModule [ "services" "buildkite-agent" ] "services.buildkite-agent has been upgraded from version 2 to version 3 and moved to an attribute set at services.buildkite-agents. Please consult the 20.03 release notes for more information.")

IMO 20.03 is old enough that we can just remove this.
