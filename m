From: "majestrate" <majestrate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lokinet: init at 0.9.9
Date: Tue, 31 May 2022 20:53:12 +0000
Message-ID: <175335.rc886121474@nixpkgs.nixlore.dev>
In-Reply-To: <175335.rc885719028@nixpkgs.nixlore.dev>
References: <175335@nixpkgs.nixlore.dev> <175335.rc885719028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175335#discussion_r886121474
X-GitHub-Login: majestrate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/lokinet.nix b/nixos/modules/services/networking/lokinet.nix
> @@ -0,0 +1,144 @@
> [...]
> +                default = "127.3.2.1";
> +                example = "127.3.2.1";
> +                description = "Address to bind to for handling DNS requests.";
> +              };
> +
> +              upstream = mkOption {
> +                type = listOf str;
> +                default = [ "1.1.1.1" ];

additionally there are like 5 distinct slightly conflicting ways to set dns on linux, then network manager decides to mangle all the settings because it thinks it knows better.
