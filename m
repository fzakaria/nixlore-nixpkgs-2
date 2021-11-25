From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] curl: update build configuration
Date: Thu, 25 Nov 2021 05:00:08 +0000
Message-ID: <145610.rc756572432@nixpkgs.nixlore.dev>
In-Reply-To: <145610.rc756467593@nixpkgs.nixlore.dev>
References: <145610@nixpkgs.nixlore.dev> <145610.rc756467593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145610#discussion_r756572432
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4360,10 +4360,19 @@ with pkgs;
> [...]
> +  curlHTTP3 = curl.override ({
> +    openssl = quictls;
> +    http3Support = true;
> +  });
> +
>    curl = curlMinimal.override ({
>      idnSupport = true;
> +    zstdSupport = true;

Aplly this PR to my HomeServer - not found visible problems.
