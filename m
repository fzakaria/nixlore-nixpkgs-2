From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kapacitor: 1.5.7 -> 1.7.0
Date: Sun, 15 Oct 2023 19:41:26 +0000
Message-ID: <259152.rc1359935163@nixpkgs.nixlore.dev>
In-Reply-To: <259152.rc1350469409@nixpkgs.nixlore.dev>
References: <259152@nixpkgs.nixlore.dev> <259152.rc1350469409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259152#discussion_r1359935163
X-GitHub-Login: totoroot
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

Because I thought they did not release version 1.7.0 yet. They did tag it, but it did not show up in the releases tab. I'll update the PR.
