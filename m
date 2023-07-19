From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsa-scarlett-gui: Fix
Date: Wed, 19 Jul 2023 07:39:46 +0000
Message-ID: <244024.c1641580320@nixpkgs.nixlore.dev>
In-Reply-To: <244024@nixpkgs.nixlore.dev>
References: <244024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244024#issuecomment-1641580320
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the %F used for? I would prefer patching the build-output in postInstall via substitueInPlace or sed because it's more update-proof than a patch we have to revisit again.

Other than that good-catch after cleanup/reboot I could reproduce the issue :)
