From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smallstep: 0.13.3 -> 0.14.6
Date: Fri, 25 Dec 2020 00:01:34 +0000
Message-ID: <93711.rc548765535@nixpkgs.nixlore.dev>
In-Reply-To: <93711.rc547980506@nixpkgs.nixlore.dev>
References: <93711@nixpkgs.nixlore.dev> <93711.rc547980506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93711#discussion_r548765535
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/step-ca/default.nix b/pkgs/tools/security/step-ca/default.nix
> @@ -1,19 +1,30 @@
> [...]
>      owner = "smallstep";
>      repo = "certificates";
>      rev = "v${version}";
> -    sha256 = "1i42j7v5a5qqqb9ng8irblfyzykhyws0394q3zac290ymjijxbnq";
> +    sha256 = "0n26692ph4q4cmrqammfazmx1k9p2bydwqc57q4hz5ni6jd31zbz";
>    };
>  
> -  goDeps = ./deps.nix;

nice catch!
