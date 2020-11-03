From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tempo: init at 0.2.0
Date: Tue, 03 Nov 2020 23:30:35 +0000
Message-ID: <102629.rc517015653@nixpkgs.nixlore.dev>
In-Reply-To: <102629.rc517011268@nixpkgs.nixlore.dev>
References: <102629@nixpkgs.nixlore.dev> <102629.rc517011268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102629#discussion_r517015653
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tracing/tempo/default.nix b/pkgs/servers/tracing/tempo/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +buildGoModule rec {
> +  version = "0.2.0";
> +  pname = "tempo";
> +
> +  src = fetchFromGitHub {
> +    rev = "v${version}";
> +    owner = "grafana";
> +    repo = "tempo";

I don't see why sorting the attributes alphabetically would be necessary and I am not aware of any guideline in place covering this %)
