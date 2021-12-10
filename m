From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imhex: init at 1.11.1
Date: Fri, 10 Dec 2021 01:21:57 +0000
Message-ID: <148646.c990488661@nixpkgs.nixlore.dev>
In-Reply-To: <148646@nixpkgs.nixlore.dev>
References: <148646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148646#issuecomment-990488661
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ah @SuperSandro2000 I changed `postFixup` phase back to `fixupPhase` because the fixupPhase broke something

What got broken exactly? We want to run fixupPhase and figure out what is broken. Maybe stripping? We could disable that with dontStrip.
