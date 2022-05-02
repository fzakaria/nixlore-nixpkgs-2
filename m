From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] htop: 3.1.2 -> 3.2.0
Date: Mon, 02 May 2022 20:42:43 +0000
Message-ID: <171222.rc863175594@nixpkgs.nixlore.dev>
In-Reply-To: <171222.patch.1fddd7401aa6@nixpkgs.nixlore.dev>
References: <171222@nixpkgs.nixlore.dev> <171222.patch.1fddd7401aa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171222#discussion_r863175594
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/htop/default.nix b/pkgs/tools/system/htop/default.nix
> @@ -5,48 +5,46 @@
> [...]
>      ''
>        ${optionalPatch sensorsSupport "${lm_sensors}/lib/libsensors.so"}
>        ${optionalPatch systemdSupport "${systemd}/lib/libsystemd.so"}
>      '';
>  
> -  meta = {
> +  meta = with lib; {
>      description = "An interactive process viewer for Linux";

```suggestion
    description = "An interactive process viewer";
```
