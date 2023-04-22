From: "thielema" <thielema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] haskellPackages: update stackage and hackage
Date: Sat, 22 Apr 2023 18:07:14 +0000
Message-ID: <227288.c1518719200@nixpkgs.nixlore.dev>
In-Reply-To: <227288@nixpkgs.nixlore.dev>
References: <227288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227288#issuecomment-1518719200
X-GitHub-Login: thielema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On Sat, 22 Apr 2023, maralorn wrote:

>     Maintained Linux packages with build failure
>
>  *  [📱❌] [🐧❌] haskellPackages.med-module @thielema

Its example "animed" depends on packages hps and hcg-minus. Both are 
deprecated. I can certainly add fixes, but cannot release to Hackage. Can 
and should I prepare custom fixes and how would I contribute them to Nix? 
Alternative would be to disable "animed" and only build "unmed2" example. 
But currently there is only one Cabal flag to build them both or none of 
them. Alternatively I could disable buildExamples flag, again.
