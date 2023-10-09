From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeswitch: patch CVE-2023-5217 and CVE-2023-44488
Date: Mon, 09 Oct 2023 13:52:30 +0000
Message-ID: <259881.rc1350340846@nixpkgs.nixlore.dev>
In-Reply-To: <259881.patch.b153175ff378@nixpkgs.nixlore.dev>
References: <259881@nixpkgs.nixlore.dev> <259881.patch.b153175ff378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259881#discussion_r1350340846
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sip/freeswitch/default.nix b/pkgs/servers/sip/freeswitch/default.nix
> @@ -110,6 +126,15 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
> +  ## TODO Validate with the next upstream release
> +  pathces = [
> +    (fetchpatch {
> +       name = "CVE-2023-5217.patch";
> +       url = "https://github.com/signalwire/freeswitch/commit/f1fb05214e4f427dcf922f531431ab649cf0622b.patch";
> +       sha256 = "sha256-6GMebE6O2EBx60NE2LSRVljaiLm9T4zTrkIpwGvaB08=";

```suggestion
       hash = "sha256-6GMebE6O2EBx60NE2LSRVljaiLm9T4zTrkIpwGvaB08=";
```
