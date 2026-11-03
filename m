From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audio-bridge: init at 2023-08-22
Date: Tue, 03 Nov 2026 14:12:48 +0000
Message-ID: <250919.rc4455830738@nixpkgs.nixlore.dev>
In-Reply-To: <250919.patch.aa2aeac64cd6@nixpkgs.nixlore.dev>
References: <250919@nixpkgs.nixlore.dev> <250919.patch.aa2aeac64cd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250919#discussion_r4455830738
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/audio-bridge/default.nix b/pkgs/applications/audio/audio-bridge/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +, lv2
> +, pkg-config
> +, tree
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "audio-bridge";
> +  version = "2023-08-22";

The unstable version scheme is wrong ([ref](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning)):

```suggestion
  version = "0-unstable-2023-08-22";
```
