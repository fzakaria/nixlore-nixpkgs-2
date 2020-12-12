From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-container: fix `nixpkgs` container options being ignored
Date: Sat, 12 Dec 2020 20:48:18 +0000
Message-ID: <106767.c743852029@nixpkgs.nixlore.dev>
In-Reply-To: <106767@nixpkgs.nixlore.dev>
References: <106767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106767#issuecomment-743852029
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (1) It sets the source for the modules that are used to evaluate the container.

Ok, now I understand the need for a `contains.<name>.pkgs`

> This PR reverts the breaking change (2) while keeping the backwards-compatible change (1).

Seems like the way to go. I'll try to review this in the next couple of days, for the moment I would suggest adding a subtest for overlays in containers to avoid more regressions in the future.
