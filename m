From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] openjdk*: disable JavaFX by default; openjfx*: add with{Media,Webkit} options and remove gtk2
Date: Sat, 04 Feb 2023 12:00:44 +0000
Message-ID: <206643.rc1096527662@nixpkgs.nixlore.dev>
In-Reply-To: <206643.patch.e5f214ff21be@nixpkgs.nixlore.dev>
References: <206643@nixpkgs.nixlore.dev> <206643.patch.e5f214ff21be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206643#discussion_r1096527662
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -211,6 +212,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - The new option `services.tailscale.useRoutingFeatures` controls various settings for using Tailscale features like exit nodes and subnet routers. If you wish to use your machine as an exit node, you can set this setting to `server`, otherwise if you wish to use an exit node you can set this setting to `client`. The strict RPF warning has been removed as the RPF will be loosened automatically based on the value of this setting.
>  
> +- `openjdk` from version 11 and above is not build with `openjfx` (i.e.: JavaFX) support by default anymore. You can re-enable it by overriding with `enableJavaFX` set to `true`, e.g.: `openjdk11.override { enableJavaFX = true; };`.

```suggestion
- `openjdk` from version 11 and above is not build with `openjfx` (i.e.: JavaFX) support by default anymore. You can re-enable it by overriding, e.g.: `openjdk11.override { enableJavaFX = true; };`.
```
