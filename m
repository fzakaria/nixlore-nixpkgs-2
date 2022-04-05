From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audacity: 3.0.2 -> 3.1.3
Date: Tue, 05 Apr 2022 15:53:38 +0000
Message-ID: <152273.rc842971150@nixpkgs.nixlore.dev>
In-Reply-To: <152273.rc842581596@nixpkgs.nixlore.dev>
References: <152273@nixpkgs.nixlore.dev> <152273.rc842581596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152273#discussion_r842971150
X-GitHub-Login: yuuyins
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

@06kellyjac This derivation does not change/enable the networking options. https://github.com/audacity/audacity/blob/ff6d6739fbe73de9c9ad3aa4e07642653604af44/CMakeLists.txt#L173, https://github.com/audacity/audacity/blob/ff6d6739fbe73de9c9ad3aa4e07642653604af44/CMakeLists.txt#L200, and further networking options in that file seem to disable by default with the value Off.
