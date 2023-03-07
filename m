From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] youtube-tui: init at 0.7.0
Date: Tue, 07 Mar 2023 12:51:12 +0000
Message-ID: <219832.rc1127807136@nixpkgs.nixlore.dev>
In-Reply-To: <219832.rc1127790403@nixpkgs.nixlore.dev>
References: <219832@nixpkgs.nixlore.dev> <219832.rc1127790403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219832#discussion_r1127807136
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/youtube-tui/default.nix b/pkgs/applications/video/youtube-tui/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  buildInputs = [
> +    openssl
> +    xorg.libxcb
> +    libsixel
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    CoreFoundation
> +    Security
> +    AppKit

I don't have a darwin machine so I have to trust you.
