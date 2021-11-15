From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mautrix-telegram: 0.10.1 -> 0.10.2, mautrix-signal: unstable-2021-08-12 -> unstable-2021-11-12, python3Packages.mautrix: 0.10.11 -> 0.11.3
Date: Mon, 15 Nov 2021 04:58:57 +0000
Message-ID: <145757.rc749005329@nixpkgs.nixlore.dev>
In-Reply-To: <145757.patch.cd75f6b2378f@nixpkgs.nixlore.dev>
References: <145757@nixpkgs.nixlore.dev> <145757.patch.cd75f6b2378f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145757#discussion_r749005329
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mautrix-signal/default.nix b/pkgs/servers/mautrix-signal/default.nix
> @@ -2,13 +2,13 @@
> [...]
>  python3.pkgs.buildPythonPackage rec {
>    pname = "mautrix-signal";
> -  version = "unstable-2021-08-12";
> +  version = "unstable-2021-11-12";
>  
>    src = fetchFromGitHub {
>      owner = "tulir";
>      repo = "mautrix-signal";

moved to https://github.com/mautrix/signal

```suggestion
    owner = "mautrix";
    repo = "signal";
```
