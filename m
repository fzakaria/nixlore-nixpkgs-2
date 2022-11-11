From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go_1_17: remove
Date: Fri, 11 Nov 2022 21:33:41 +0000
Message-ID: <185756.rc1020570966@nixpkgs.nixlore.dev>
In-Reply-To: <185756.rc1020470550@nixpkgs.nixlore.dev>
References: <185756@nixpkgs.nixlore.dev> <185756.rc1020470550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185756#discussion_r1020570966
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/filtron/default.nix b/pkgs/servers/filtron/default.nix
> @@ -11,7 +11,7 @@ buildGoModule rec {
>      sha256 = "18d3h0i2sfqbc0bjx26jm2n9f37zwp8z9z4wd17sw7nvkfa72a26";
>    };
>  
> -  vendorSha256 = "05q2g591xl08h387mm6njabvki19yih63dfsafgpc9hyk5ydf2n9";
> +  vendorSha256 = null; #vendorSha256 = "";

The hash isn't reproducible with 1.17.
