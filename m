From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/wpa_supplicant: add safe secret handling
Date: Sat, 25 Sep 2021 16:41:34 +0000
Message-ID: <134618.rc716069338@nixpkgs.nixlore.dev>
In-Reply-To: <134618.patch.52b9dd7bf69f@nixpkgs.nixlore.dev>
References: <134618@nixpkgs.nixlore.dev> <134618.patch.52b9dd7bf69f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134618#discussion_r716069338
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
> @@ -242,7 +287,15 @@ in {
>                  </citerefentry>
>                  for example configurations.
> 
> -                Mutually exclusive with <varname>psk</varname> and <varname>pskRaw</varname>.
> +                <warning><para>
> +                  Be aware that this will be written to the nix store
> +                  in plaintext! Use an enviroment variable for secrets.

```suggestion
                  in plaintext! Use an environment variable for secrets.
```
