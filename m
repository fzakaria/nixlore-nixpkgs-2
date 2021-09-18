From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] use buildcatrust to generate trust stores
Date: Sat, 18 Sep 2021 08:10:13 +0000
Message-ID: <136777.rc711545203@nixpkgs.nixlore.dev>
In-Reply-To: <136777.patch.9415562f1f62@nixpkgs.nixlore.dev>
References: <136777@nixpkgs.nixlore.dev> <136777.patch.9415562f1f62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136777#discussion_r711545203
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/custom-ca.nix b/nixos/tests/custom-ca.nix
> @@ -153,17 +151,21 @@ in
> [...]
> +      "firefox",
>        "chromium",
> -      "falkon",
> +      # "falkon",  # Falkon is broken because kwallet is broken.
>        "midori"
>      ]
> -    errors = ["Security Risk", "not private", "Certificate Error", "Security"]
> +    errors = {

Good idea!
