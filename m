From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octoprint: 1.8.4 -> 1.8.6
Date: Tue, 18 Oct 2022 09:48:03 +0000
Message-ID: <196446.rc997979329@nixpkgs.nixlore.dev>
In-Reply-To: <196446.patch.17bbf15d66e4@nixpkgs.nixlore.dev>
References: <196446@nixpkgs.nixlore.dev> <196446.patch.17bbf15d66e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196446#discussion_r997979329
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/default.nix b/pkgs/applications/misc/octoprint/default.nix
> @@ -74,13 +74,13 @@ let
> [...]
> +              version = "1.8.5";
>  
>                src = fetchFromGitHub {
>                  owner = "OctoPrint";
>                  repo = "OctoPrint";
>                  rev = version;
> -                hash = "sha256-oYP+K7WBkYP7gajXZdbZso17u+GeyrIgEbhNjwRXbAo=";
> +                hash = "sha256-dwDx8ktUeva7a1AZJuIdsk4GvZGm3HNDXfsVR0OuscU=";

When trying to build I get the following error:

```
error: hash mismatch in fixed-output derivation '/nix/store/hk89fyq6jq736rx1p8f345lk3b09x2ph-source.drv':
         specified: sha256-dwDx8ktUeva7a1AZJuIdsk4GvZGm3HNDXfsVR0OuscU=
            got:    sha256-6KWkoLTuhYdwH3oi3mFtXascHqQ1cdL6oPx28/dczyM=
error: 1 dependencies of derivation '/nix/store/kz9zna2wg8fqa38cxhmc07zi0xcmsx1x-python3.10-OctoPrint-1.8.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/spfgkrvwrl33vhh6dwlizdlrp4hzmv9x-review-shell.drv' failed to build
```
