From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs manual: Don't render Contributing section
Date: Tue, 18 Jul 2023 22:55:23 +0000
Message-ID: <244056.c1641092415@nixpkgs.nixlore.dev>
In-Reply-To: <244056@nixpkgs.nixlore.dev>
References: <244056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244056#issuecomment-1641092415
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another reason why we should do this: The contributing section is currently available in the stable manual, so users could read a contribution section that is outdated by up to 6 months (until the next release). We _could_ try to ensure that all changes to the contribution section get backported to stable, but that seems like a pain. Always linking users to the main branch's `CONTRIBUTING.md` won't have that problem.
