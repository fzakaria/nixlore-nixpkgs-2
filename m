From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/jitsi-meet: updated prosody, support secure domain setup and Excalidraw whiteboards
Date: Mon, 01 May 2023 21:46:12 +0000
Message-ID: <227588.rc1181917569@nixpkgs.nixlore.dev>
In-Reply-To: <227588.patch.1f438f858fea@nixpkgs.nixlore.dev>
References: <227588@nixpkgs.nixlore.dev> <227588.patch.1f438f858fea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227588#discussion_r1181917569
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
> @@ -409,17 +544,28 @@ in
> [...]
> -      #} (lib.mkIf cfg.jibri.enable {
> -       } (lib.mkIf (config.services.jibri.enable || cfg.jibri.enable) {
> -         jicofo.jibri = {
> -           brewery-jid = "JibriBrewery@internal.${cfg.hostName}";
> -           pending-timeout = "90";
> -         };
> -      })];
> +        #} (lib.mkIf cfg.jibri.enable {

```suggestion
```
