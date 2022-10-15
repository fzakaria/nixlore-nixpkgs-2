From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntfy-sh: init module
Date: Sat, 15 Oct 2022 14:44:03 +0000
Message-ID: <189269.c1279759439@nixpkgs.nixlore.dev>
In-Reply-To: <189269@nixpkgs.nixlore.dev>
References: <189269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189269#issuecomment-1279759439
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the possible extra work, but I think the service would be even better if it could be started as an unprivileged user. When this runs on ports above 1024, there's no reason to run it as root. Perhaps this could even be configurable?
