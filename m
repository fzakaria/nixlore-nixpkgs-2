From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] github-runner: switch to `buildDotnetModule`
Date: Wed, 29 Mar 2023 12:15:19 +0000
Message-ID: <218455.c1488492156@nixpkgs.nixlore.dev>
In-Reply-To: <218455@nixpkgs.nixlore.dev>
References: <218455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218455#issuecomment-1488492156
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: This broke using Nix, as it added LD_LIBRARY_PATH to `/var/lib/github-runner/xxx/.env`. Removing it and restarting the github-runner fixes it.
