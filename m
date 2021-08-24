From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nhentai: init -> 0.4.16
Date: Tue, 24 Aug 2021 14:05:46 +0000
Message-ID: <135489.rc694884757@nixpkgs.nixlore.dev>
In-Reply-To: <135489.r737272389@nixpkgs.nixlore.dev>
References: <135489@nixpkgs.nixlore.dev> <135489.r737272389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135489#discussion_r694884757
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nhentai/default.nix b/pkgs/applications/misc/nhentai/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    tabulate
> +    future
> +  ];
> +  meta = with lib; {
> +    homepage = "https://github.com/RicterZ/nhentai";
> +    description = "nHentai is a CLI tool for downloading doujinshi from <http://nhentai.net>";
> +    license = licenses.mit;
> +    maintainers = with maintaners; [];

Will be great if you can add yourself as a maintainer.
