From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackmix: 0.5.2 -> 0.6.0
Date: Fri, 30 Oct 2020 01:57:31 +0000
Message-ID: <102124.rc514693112@nixpkgs.nixlore.dev>
In-Reply-To: <102124.patch.5949927de45d@nixpkgs.nixlore.dev>
References: <102124@nixpkgs.nixlore.dev> <102124.patch.5949927de45d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102124#discussion_r514693112
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/jackmix/default.nix b/pkgs/applications/audio/jackmix/default.nix
> @@ -21,11 +25,11 @@ stdenv.mkDerivation {
> [...]
>      description = "Matrix-Mixer for the Jack-Audio-connection-Kit";
> -    homepage = "http://www.arnoldarts.de/jackmix/";
> -    license = stdenv.lib.licenses.gpl2;
> -    maintainers = [ stdenv.lib.maintainers.kampfschlaefer ];
> -    platforms = stdenv.lib.platforms.linux;
> +    homepage = "https://github.com/kampfschlaefer/jackmix";
> +    license = licenses.gpl2;
> +    maintainers = [ maintainers.kampfschlaefer ];

```suggestion
    maintainers = with maintainers; [ kampfschlaefer ];
```
