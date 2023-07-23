From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emulationstation: 2.0.1a -> 2.12.0.rp-dev
Date: Sun, 23 Jul 2023 19:20:38 +0000
Message-ID: <245067.rc1271546303@nixpkgs.nixlore.dev>
In-Reply-To: <245067.patch.3cd3df9d2baa@nixpkgs.nixlore.dev>
References: <245067@nixpkgs.nixlore.dev> <245067.patch.3cd3df9d2baa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245067#discussion_r1271546303
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/emulationstation/default.nix b/pkgs/applications/emulators/emulationstation/default.nix
> @@ -1,34 +1,72 @@
> [...]
>    src = fetchFromGitHub {
> -    owner = "Aloshi";
> +    owner = "RetroPie";
>      repo = "EmulationStation";
> -    rev = "646bede3d9ec0acf0ae378415edac136774a66c5";
> -    sha256 = "0cm0sq2wri2l9cvab1l0g02za59q7klj0h3p028vr96n6njj4w9v";
> +    rev = "30cbdeb7cd667ac9d6a836995a17004e8d84339a";
> +    sha256 = "sha256-jA3wLf/s9UlsP8h66aMOLZmLfTu7Zjhmt+BX6lmBreM=";

```suggestion
    hash = "sha256-jA3wLf/s9UlsP8h66aMOLZmLfTu7Zjhmt+BX6lmBreM=";
```
