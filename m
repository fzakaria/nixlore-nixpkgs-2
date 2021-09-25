From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/wpa_supplicant: add safe secret handling
Date: Sat, 25 Sep 2021 16:41:03 +0000
Message-ID: <134618.rc716069276@nixpkgs.nixlore.dev>
In-Reply-To: <134618.patch.52b9dd7bf69f@nixpkgs.nixlore.dev>
References: <134618@nixpkgs.nixlore.dev> <134618.patch.52b9dd7bf69f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134618#discussion_r716069276
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
> @@ -165,10 +199,14 @@ in {
>                  The network's pre-shared key in plaintext defaulting
>                  to being a network without any authentication.
> 
> -                Be aware that these will be written to the nix store
> -                in plaintext!
> +                <warning><para>
> +                  Be aware that this will be written to the nix store
> +                  in plaintext! Use an enviroment variable instead.

```suggestion
                  in plaintext! Use an environment variable instead.
```
