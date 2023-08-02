From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dae: 0.2.2 -> 0.2.3
Date: Wed, 02 Aug 2023 16:50:25 +0000
Message-ID: <246799.rc1282181602@nixpkgs.nixlore.dev>
In-Reply-To: <246799.patch.db7572d92d18@nixpkgs.nixlore.dev>
References: <246799@nixpkgs.nixlore.dev> <246799.patch.db7572d92d18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246799#discussion_r1282181602
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dae/default.nix b/pkgs/tools/networking/dae/default.nix
> @@ -9,17 +9,17 @@
> [...]
> +  version = "0.2.3";
>  
>    src = fetchFromGitHub {
>      owner = "daeuniverse";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-PAdhIhX2hXCgg3NAZR0k8d1I/qQ8Cs8bNT6s6tZ5t4E=";
> +    sha256 = "sha256-Fk3xpQ8xuZMPulMFZb5fnN0Tisk13XRx49vBN5coanQ=";

```suggestion
    hash = "sha256-Fk3xpQ8xuZMPulMFZb5fnN0Tisk13XRx49vBN5coanQ=";
```
