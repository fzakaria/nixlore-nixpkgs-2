From: "rsynnest" <rsynnest@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/unifi-video module and supporting packages
Date: Tue, 27 Apr 2021 03:50:20 +0000
Message-ID: <120297.rc620832942@nixpkgs.nixlore.dev>
In-Reply-To: <120297.rc619892573@nixpkgs.nixlore.dev>
References: <120297@nixpkgs.nixlore.dev> <120297.rc619892573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120297#discussion_r620832942
X-GitHub-Login: rsynnest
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

There isn't really a download page anymore besides this one, the deb is just an unlisted direct link.
