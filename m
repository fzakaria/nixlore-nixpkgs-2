From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element: 1.7.28 -> 1.7.29
Date: Mon, 24 May 2021 21:57:04 +0000
Message-ID: <124276.rc638309221@nixpkgs.nixlore.dev>
In-Reply-To: <124276.rc638162082@nixpkgs.nixlore.dev>
References: <124276@nixpkgs.nixlore.dev> <124276.rc638162082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124276#discussion_r638309221
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/element/element-desktop.nix b/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
> @@ -8,12 +8,12 @@
> [...]
> -  version = "1.7.28";
> +  version = "1.7.29";
>    src = fetchFromGitHub {
>      owner = "vector-im";
>      repo = "element-desktop";
>      rev = "v${version}";
> -    sha256 = "0p88gw1y37q35qqf94w3qlb84s2shm41n1pw5fgx0c0ymlzpl636";
> +    sha256 = "sha256-nCtgVVOdjZ/OK8gMInBbNeuJadchDYUO2UQxEmcOm4s=";

`nix to-base32 sha256-...`.

That said I don't see a real need to it since the minimum Nix version we now have in `nixpkgs` is 2.2 which supports these SRI-style hashes already
