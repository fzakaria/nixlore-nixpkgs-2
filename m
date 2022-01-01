From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokio-console: init at 0.1.0
Date: Sat, 01 Jan 2022 13:30:27 +0000
Message-ID: <151383.rc777109662@nixpkgs.nixlore.dev>
In-Reply-To: <151383.patch.6245018b1960@nixpkgs.nixlore.dev>
References: <151383@nixpkgs.nixlore.dev> <151383.patch.6245018b1960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151383#discussion_r777109662
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/tokio-console/default.nix b/pkgs/development/tools/tokio-console/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    repo = "console";
> +    rev = "tokio-console-v${version}";
> +    sha256 = "sha256-1wxRTdDmgTlGJ3W1txDA/3Rnccs3KBw55vprrGaVnkg=";
> +  };
> +
> +  cargoSha256 = "sha256-RScu5V55OowwWHi3MLjW8DPlTMA/IEBYFt4VUDUHPKo=";
> +
> +  nativeBuildInputs = [ protobuf ];

Maybe this should go to `buildInputs`?
```suggestion
  buildInputs = [ protobuf ];
```
