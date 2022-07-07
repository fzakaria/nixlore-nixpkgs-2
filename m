From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apple_sdk_11_0: make available for use on x86_64-darwin
Date: Thu, 07 Jul 2022 14:55:28 +0000
Message-ID: <176661.c1177745028@nixpkgs.nixlore.dev>
In-Reply-To: <176661@nixpkgs.nixlore.dev>
References: <176661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176661#issuecomment-1177745028
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I’m (also?) running a nixpkgs-review of #179622 with these changes cherry-picked on top (and using the 11.0 SDK’s `callPackage`).

The only failure so far is a hash mismatch, which I assume it will tell me what when it is done (since the fixed output derivation is just named “source”). There is still a lot to build though.
