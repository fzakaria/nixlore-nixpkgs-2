From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] home-assistant: 2020.12.2 -> 2021.1.0 (+entourage)
Date: Fri, 22 Jan 2021 16:09:44 +0000
Message-ID: <108602.c765515438@nixpkgs.nixlore.dev>
In-Reply-To: <108602@nixpkgs.nixlore.dev>
References: <108602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108602#issuecomment-765515438
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt How can I get more output? The deployment command above is mostly just running `nixos-rebuild switch -v --show-trace --flake ${targetPath}/machine-config` on the server, not sure how to get the testPhase output.

EDIT: also, the build takes suspicously long ( ~2-3 min for the home-assistant derivation)
