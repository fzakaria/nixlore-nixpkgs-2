From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shellhub-agent: Add service and package expressions
Date: Mon, 07 Dec 2020 22:03:05 +0000
Message-ID: <104419.rc537866587@nixpkgs.nixlore.dev>
In-Reply-To: <104419.rc537710083@nixpkgs.nixlore.dev>
References: <104419@nixpkgs.nixlore.dev> <104419.rc537710083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104419#discussion_r537866587
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/shellhub-agent/default.nix b/pkgs/applications/networking/shellhub-agent/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  vendorSha256 = "19gsfhh6idqysdxhpq45sq35gw19adz9lp83krjlhzj1vqm59qma";
> +
> +  buildFlagsArray = [ "-ldflags=-s -w -X main.AgentVersion=v${version}" ];
> +
> +  meta = with stdenv.lib; {
> +    description =
> +      "ShellHub enables easy access any Linux device behind firewall and NAT";

Applied.
