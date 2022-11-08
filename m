From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] GitHub runners: configurable user, environment, and service overrides + multiple runners
Date: Tue, 08 Nov 2022 15:23:28 +0000
Message-ID: <176691.c1307394007@nixpkgs.nixlore.dev>
In-Reply-To: <176691@nixpkgs.nixlore.dev>
References: <176691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176691#issuecomment-1307394007
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They run as `DynamicUser` now.

Has been running with `DynamicUser=true` from the start:

https://github.com/NixOS/nixpkgs/blob/f4af2f267a4a2e47277078e498b69400b6859478/nixos/modules/services/continuous-integration/github-runner.nix#L260
