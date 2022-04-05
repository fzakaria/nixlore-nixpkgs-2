From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audacity: 3.0.2 -> 3.1.3
Date: Tue, 05 Apr 2022 09:40:19 +0000
Message-ID: <152273.rc842581596@nixpkgs.nixlore.dev>
In-Reply-To: <152273.patch.747d2ec39cbe@nixpkgs.nixlore.dev>
References: <152273@nixpkgs.nixlore.dev> <152273.patch.747d2ec39cbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152273#discussion_r842581596
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/audacity/default.nix b/pkgs/applications/audio/audacity/default.nix
> @@ -74,41 +81,31 @@ let
> [...]
> -  pname = "audacity";
> -  # nixpkgs-update: no auto update
> -  # Humans too! Let's wait to see how the situation with
> -  # https://github.com/audacity/audacity/issues/1213 develops before
> -  # pulling any updates that are subject to this privacy policy. We
> -  # may wish to switch to a fork, but at the time of writing
> -  # (2021-07-05) it's too early to tell how well any of the forks will
> -  # be maintained.

https://github.com/audacity/audacity/issues/1213#issuecomment-892546601

> for folks who build Audacity (e.g. distros) networking has to be positively enabled

So in this scenario we've not positively enabled it here have we?
