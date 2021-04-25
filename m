From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/unifi-video module and supporting packages
Date: Sun, 25 Apr 2021 22:57:45 +0000
Message-ID: <120297.rc619892573@nixpkgs.nixlore.dev>
In-Reply-To: <120297.patch.73609958b528@nixpkgs.nixlore.dev>
References: <120297@nixpkgs.nixlore.dev> <120297.patch.73609958b528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120297#discussion_r619892573
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/unifi-video/default.nix b/pkgs/servers/unifi-video/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  meta = with lib; {
> +    description = "Unifi Video NVR (aka Airvision) is a software package for controlling Unifi cameras";
> +    longDescription = ''
> +      Unifi Video is the NVR server software which can monitor and
> +      record footage from supported Unifi video cameras
> +    '';
> +    homepage = "https://www.ui.com";
> +    downloadPage = "https://www.ui.com/download/unifi-video/";

That link redirects to the generic download page.
