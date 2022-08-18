From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/endlessh-go: add module
Date: Thu, 18 Aug 2022 07:38:26 +0000
Message-ID: <187026.rc948756153@nixpkgs.nixlore.dev>
In-Reply-To: <187026.patch.99dc9b9c164a@nixpkgs.nixlore.dev>
References: <187026@nixpkgs.nixlore.dev> <187026.patch.99dc9b9c164a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187026#discussion_r948756153
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/endlessh-go.nix b/nixos/modules/services/security/endlessh-go.nix
> @@ -0,0 +1,107 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.services.endlessh-go;
> +in
> +{
> +  options.services.endlessh-go = {
> +    enable = mkEnableOption "endlessh-go service.";

```suggestion
    enable = mkEnableOption "endlessh-go service";
```
the `.` is added too
