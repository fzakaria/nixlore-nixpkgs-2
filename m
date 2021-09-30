From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] higan: 110 -> 115+unstable=2021-08-18
Date: Thu, 30 Sep 2021 14:58:30 +0000
Message-ID: <140043.rc719495139@nixpkgs.nixlore.dev>
In-Reply-To: <140043.patch.ad7eb5b4e60f@nixpkgs.nixlore.dev>
References: <140043@nixpkgs.nixlore.dev> <140043.patch.ad7eb5b4e60f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140043#discussion_r719495139
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/higan/default.nix b/pkgs/misc/emulators/higan/default.nix
> @@ -1,135 +1,158 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "higan-emu";
>      repo = "higan";
> -    rev = "v${version}";
> -    sha256 = "11rvm53c3p2f6zk8xbyv2j51xp8zmqnch7zravhj3fk590qrjrr2";
> +    rev = "9bf1b3314b2bcc73cbc11d344b369c31562aff10";
> +    hash = "sha256-HZItJ97x20OjFKv2OVbMja7g+c1ZXcgcaC/XDe3vMZM=";

```suggestion
    sha256 = "sha256-HZItJ97x20OjFKv2OVbMja7g+c1ZXcgcaC/XDe3vMZM=";
```
