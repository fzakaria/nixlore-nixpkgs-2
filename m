From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kapacitor: 1.5.7 -> 1.7.0
Date: Mon, 09 Oct 2023 15:39:14 +0000
Message-ID: <259152.rc1350469409@nixpkgs.nixlore.dev>
In-Reply-To: <259152.patch.d635e36bc699@nixpkgs.nixlore.dev>
References: <259152@nixpkgs.nixlore.dev> <259152.patch.d635e36bc699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259152#discussion_r1350469409
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/kapacitor/default.nix b/pkgs/servers/monitoring/kapacitor/default.nix
> @@ -1,23 +1,94 @@
> [...]
> +  version = "unstable-2023-08-18";
>  
>    src = fetchFromGitHub {
>      owner = "influxdata";
>      repo = "kapacitor";
> -    rev = "v${version}";
> -    sha256 = "0lzx25d4y5d8rsddgnypfskcxa5qlwc294sdzmn8dlq995yphpac";
> +    rev = "8436c1c3ea022f1102eddab75231df3664f6baf6";

why aren't you using the upstream tag? https://github.com/influxdata/kapacitor/releases/tag/v1.7.0
