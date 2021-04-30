From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] phosh: init at 0.10.2
Date: Fri, 30 Apr 2021 19:13:53 +0000
Message-ID: <121226.rc624125799@nixpkgs.nixlore.dev>
In-Reply-To: <121226.rc623700661@nixpkgs.nixlore.dev>
References: <121226@nixpkgs.nixlore.dev> <121226.rc623700661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121226#discussion_r624125799
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7530,10 +7530,16 @@ in
>  
>    philter = callPackage ../tools/networking/philter { };
>  
> +  phoc = callPackage ../applications/misc/phoc {
> +    wlroots = wlroots_0_12;

I think Phosh (and probably most others if they are actively maintained) will eventually switch, as 0.13 was just released less than a month ago. I say it's more of a case of wlroots breaking things rather than downstream projects requiring non-standard versions for the long-term.
