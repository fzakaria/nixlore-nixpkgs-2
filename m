From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhhyou.lv2: init at unstable-2020-07-31
Date: Sat, 06 Jun 2020 18:05:43 +0000
Message-ID: <89171.rc436288497@nixpkgs.nixlore.dev>
In-Reply-To: <89171.rc432972196@nixpkgs.nixlore.dev>
References: <89171@nixpkgs.nixlore.dev> <89171.rc432972196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89171#discussion_r436288497
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11065,6 +11065,8 @@ in
>  
>    uhd = callPackage ../applications/radio/uhd { };
>  
> +  uhhyou.lv2 = callPackage ../applications/audio/uhhyou.lv2 { };

> Have you seen #89547?

No! (:clap: to @FRidh for taking over this!) @magnetophon it'll be helpful if you'd wait for upstream to respond to the issues we presented to them regarding this plugin and help @FRidh test their changes at #89547 . Afterwards, I'd suggest posting a diff adding this plugin to to #89547 and ask @FRidh to apply it as well.
