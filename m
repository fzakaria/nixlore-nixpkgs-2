From: "MrTarantoga" <MrTarantoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] RStudio: 2022.02.3+492 -> 2022.07.1.+554
Date: Wed, 14 Sep 2022 09:35:19 +0000
Message-ID: <185154.rc970562592@nixpkgs.nixlore.dev>
In-Reply-To: <185154.rc967044884@nixpkgs.nixlore.dev>
References: <185154@nixpkgs.nixlore.dev> <185154.rc967044884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185154#discussion_r970562592
X-GitHub-Login: MrTarantoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
> @@ -196,7 +197,6 @@ in
>        done
>  
>        rm -r $out/lib/rstudio/{INSTALL,COPYING,NOTICE,README.md,SOURCE,VERSION}
> -      rm -r $out/lib/rstudio/bin/{pandoc/pandoc,pandoc}

Yes, pandoc is mandatory as part of the pdf and html export functionality.
