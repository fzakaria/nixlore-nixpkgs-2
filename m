From: "NeverBehave" <NeverBehave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] novnc: init at 1.3.0
Date: Tue, 11 Jan 2022 03:22:54 +0000
Message-ID: <153540.c1009564411@nixpkgs.nixlore.dev>
In-Reply-To: <153540@nixpkgs.nixlore.dev>
References: <153540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153540#issuecomment-1009564411
X-GitHub-Login: NeverBehave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres I find a similar example here: https://github.com/NixOS/nixpkgs/blob/nixos-21.11/pkgs/applications/misc/fluidd/default.nix

Fluidd is also like a static apps like novnc (while novnc also can be considered as a library), and it seems there is an web-app section https://github.com/NixOS/nixpkgs/blob/nixos-21.11/nixos/modules/services/web-apps/fluidd.nix seems do more integration. 

I am not sure about the later one since it is really opinionated to me. However, fluidd itself was added using similar fashion. If the utils is still considered necessary, I believe it would be more like a service rather than an installation.
