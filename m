From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shipyard: init at 0.1.17
Date: Mon, 03 Aug 2020 18:05:35 +0000
Message-ID: <94561.rc464577481@nixpkgs.nixlore.dev>
In-Reply-To: <94561.patch.6780f6c60714@nixpkgs.nixlore.dev>
References: <94561@nixpkgs.nixlore.dev> <94561.patch.6780f6c60714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94561#discussion_r464577481
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/shipyard/default.nix b/pkgs/tools/virtualization/shipyard/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    rev = "v${version}";
> +    owner = "shipyard-run";
> +    repo = pname;
> +    sha256 = "035a12sl1my1fgvjab9la6j0r79ph9kkrycqrzgg08iz6kn23pjz";
> +  };
> +
> +  subPackages = [ "." ];
> +  vendorSha256 = "03qhvrpm6d1h6501885zac2gxa9q449rs7y82r2arhz6mky4p2lw";

Please move this line to be right below `src`.
