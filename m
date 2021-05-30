From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ustreamer
Date: Sun, 30 May 2021 18:11:59 +0000
Message-ID: <124955.rc642110083@nixpkgs.nixlore.dev>
In-Reply-To: <124955.patch.acf2a84d49f0@nixpkgs.nixlore.dev>
References: <124955@nixpkgs.nixlore.dev> <124955.patch.acf2a84d49f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124955#discussion_r642110083
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/ustreamer/default.nix b/pkgs/applications/video/ustreamer/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp ustreamer $out/bin/
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/pikvm/ustreamer";
> +    description = "µStreamer - Lightweight and fast MJPG-HTTP streamer";

> [...] For brevity, don’t repeat the name of package — just describe what it does.

 ­— https://nixos.org/manual/nixpkgs/stable/#sec-standard-meta-attributes

```suggestion
    description = "Lightweight and fast MJPG-HTTP streamer";
```
