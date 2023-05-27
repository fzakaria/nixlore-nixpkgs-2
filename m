From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init livekit and livekit-cli
Date: Sat, 27 May 2023 13:46:00 +0000
Message-ID: <193736.rc1207984611@nixpkgs.nixlore.dev>
In-Reply-To: <193736.patch.df2e3c13590c@nixpkgs.nixlore.dev>
References: <193736@nixpkgs.nixlore.dev> <193736.patch.df2e3c13590c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193736#discussion_r1207984611
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/livekit/default.nix b/pkgs/servers/livekit/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  subPackages = [ "cmd/server" ];
> +
> +  postInstall = ''
> +    mv "$out/bin/server" "$out/bin/livekit"
> +  '';
> +
> +  meta = with lib; {
> +    description = "Scalable, high-performance WebRTC SFU";

Current description from GitHub is:

> Real-time video, audio and data for developers
