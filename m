From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser: build with buildMozillaMach
Date: Sun, 21 May 2023 22:50:53 +0000
Message-ID: <233305.rc1199840049@nixpkgs.nixlore.dev>
In-Reply-To: <233305.rc1199839760@nixpkgs.nixlore.dev>
References: <233305@nixpkgs.nixlore.dev> <233305.rc1199839760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233305#discussion_r1199840049
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/mullvad-browser/default.nix b/pkgs/applications/networking/browsers/mullvad-browser/default.nix
> @@ -1,233 +1,44 @@
> [...]
> -    runHook postInstall
> -  '';
> -
> -  meta = with lib; {
> -    description = "Privacy-focused browser made in a collaboration between The Tor Project and Mullvad";
> -    homepage = "https://mullvad.net/en/browser";
> -    platforms = attrNames srcs;
> -    maintainers = with maintainers; [ felschr ];

oops, i just wrote it from scratch. ill add them in a sec
