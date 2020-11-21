From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shellhub-agent: Add service and package expressions
Date: Sat, 21 Nov 2020 00:22:46 +0000
Message-ID: <104419.rc528036400@nixpkgs.nixlore.dev>
In-Reply-To: <104419.rc528019667@nixpkgs.nixlore.dev>
References: <104419@nixpkgs.nixlore.dev> <104419.rc528019667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104419#discussion_r528036400
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/shellhub-agent/default.nix b/pkgs/applications/networking/shellhub-agent/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  vendorSha256 = "1k4i6jvf7xivk3ahsd7a1lj3s6rzdanig50qpc6rx4swvcidi2pa";
> +
> +  preConfigure = "cd agent";
> +
> +  buildFlagsArray = [ "-ldflags=-s -w -X main.AgentVersion=v${version}" ];
> +
> +  meta = with stdenv.lib; {
> +    description =

Sure; I'll rework it.
