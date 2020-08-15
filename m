From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule/vend: use upstream instead of fork
Date: Sat, 15 Aug 2020 06:46:43 +0000
Message-ID: <95487.rc470946369@nixpkgs.nixlore.dev>
In-Reply-To: <95487.rc470943596@nixpkgs.nixlore.dev>
References: <95487@nixpkgs.nixlore.dev> <95487.rc470943596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95487#discussion_r470946369
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/aerc/default.nix b/pkgs/applications/networking/mailreaders/aerc/default.nix
> @@ -14,7 +14,7 @@ buildGoModule rec {
>    };
>  
>    runVend = true;
> -  vendorSha256 = "0avdvbhv1jlisiicpi5vshz28a2p2fgnlrag9zngzglcrbhdd1rn";
> +  vendorSha256 = "13zs5113ip85yl6sw9hzclxwlnrhy18d39vh9cwbq97dgnh9rz89";

Upstreams implementation of replacements seems to handle duplicates in the vendor folder.
