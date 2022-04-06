From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python39Packages.twisted fails to build on darwin
Date: Wed, 06 Apr 2022 16:56:28 +0000
Message-ID: <166912.c1090492084@nixpkgs.nixlore.dev>
In-Reply-To: <166912@nixpkgs.nixlore.dev>
References: <166912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166912#issuecomment-1090492084
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I guess the patch isn't applied on Linux at all for some reason.

Wow, I see it now. The `patchPhase` gets overridden on Linux. That's why it doesn't fail on Linux, because it doesn't apply it. And that's also why it fails everywhere else.
