From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Tue, 21 Nov 2023 21:52:55 +0000
Message-ID: <256230.c1821757727@nixpkgs.nixlore.dev>
In-Reply-To: <256230@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#issuecomment-1821757727
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does Ofborg build individual `passthru.tests` attributes separately, or does it try to e.g. assemble them in a `buildEnv`? Because in the latter case a derivation with `requiredSystemFeatures = [ "cuda" ]` would halt all of the tests, including those that Ofborg would normally build
