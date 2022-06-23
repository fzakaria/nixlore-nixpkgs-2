From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trino-cli: init at 387
Date: Thu, 23 Jun 2022 17:38:47 +0000
Message-ID: <178753.rc905297837@nixpkgs.nixlore.dev>
In-Reply-To: <178753.rc905261328@nixpkgs.nixlore.dev>
References: <178753@nixpkgs.nixlore.dev> <178753.rc905261328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178753#discussion_r905297837
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35630,4 +35630,7 @@ with pkgs;
>    honeyvent = callPackage ../servers/tracing/honeycomb/honeyvent { };
>  
>    mictray = callPackage ../tools/audio/mictray { };
> +
> +  trino-cli = callPackage ../development/tools/database/trino-cli { };

Yeah, it's messy, but we can't fix it without breaking all PRs touching that file.

In the meantime putting them all at the bottom of the file is the worst option. 
There's also another PR that was opened today that did. 
If we merged either, the other one would have a merge conflict. 
Better to disperse it
