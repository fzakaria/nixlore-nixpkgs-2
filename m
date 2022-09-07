From: "pmarreck" <pmarreck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davinci-resolve.beta: init at 17.4.6
Date: Wed, 07 Sep 2022 14:24:10 +0000
Message-ID: <167113.c1239462017@nixpkgs.nixlore.dev>
In-Reply-To: <167113@nixpkgs.nixlore.dev>
References: <167113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167113#issuecomment-1239462017
X-GitHub-Login: pmarreck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stepcut Based on this https://bbs.archlinux.org/viewtopic.php?id=274702, it's possible for a single qt5 plugin to break qt5... which seems insane in this case since (at least according to semver) such a minor version increase _shouldn't_ break any API, although I admire their strictness, I guess?... I wonder if Blackmagic's released another beta since this ticket was last updated.

I'm impressed by all the work done here so far; it's really a sell on NixOS since it seems (from googling issues on other linux distros with this app... and there are a lot) that if it works at all, it's completely by accident, which explains why something like `buildFHSUserEnv` might seem necessary; dynamically linking to libraries that are not explicitly declared as dependencies (along with versions) should be considered "illegal" in C[++] coding at this point, but whatevs, I know Nix's been trying to fix that since inception
