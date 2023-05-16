From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.thumbfast: init at unstable-2023-05-12
Date: Tue, 16 May 2023 01:01:09 +0000
Message-ID: <231474.rc1194491864@nixpkgs.nixlore.dev>
In-Reply-To: <231474.patch.a16f66e40758@nixpkgs.nixlore.dev>
References: <231474@nixpkgs.nixlore.dev> <231474.patch.a16f66e40758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231474#discussion_r1194491864
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/thumbfast.nix b/pkgs/applications/video/mpv/scripts/thumbfast.nix
> @@ -0,0 +1,40 @@
> [...]
> +    cp -r thumbfast.lua $out/share/mpv/scripts/thumbfast.lua
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.scriptName = "thumbfast.lua";
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
