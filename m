From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser: build with buildMozillaMach
Date: Sun, 21 May 2023 22:48:36 +0000
Message-ID: <233305.rc1199839760@nixpkgs.nixlore.dev>
In-Reply-To: <233305.patch.46498d8032f4@nixpkgs.nixlore.dev>
References: <233305@nixpkgs.nixlore.dev> <233305.patch.46498d8032f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233305#discussion_r1199839760
X-GitHub-Login: mweinelt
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

cc @felschr 

(maintainer didn't get requested, because you removed them)
