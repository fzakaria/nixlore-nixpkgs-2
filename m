From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetModule: add option to make a self-contained build
Date: Tue, 26 Jul 2022 13:36:23 +0000
Message-ID: <182273.c1195494804@nixpkgs.nixlore.dev>
In-Reply-To: <182273@nixpkgs.nixlore.dev>
References: <182273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182273#issuecomment-1195494804
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for this!
I haven't tested `selfContainedBuild = false` builds, but `selfContainedBuild = true` allows me to compile #182972, and the resulting program seems to work as intended.
