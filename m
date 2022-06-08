From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keycloak: CRC errors on keycloak 17.0.1
Date: Wed, 08 Jun 2022 17:52:19 +0000
Message-ID: <170539.c1150218503@nixpkgs.nixlore.dev>
In-Reply-To: <170539@nixpkgs.nixlore.dev>
References: <170539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170539#issuecomment-1150218503
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, it does look like the zlib patch fixes the issue, though I cannot build the closure, I have failures on… some derivation, which is difficult to read due to the way nix-build output logs.

FIX: that was a temporary issue due to resource exhaustion, it completely fixes my issue.
