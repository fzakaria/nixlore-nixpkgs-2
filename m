From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osu-lazer: fix runtime error and bump to 2020.1225.0
Date: Thu, 24 Dec 2020 19:55:49 +0000
Message-ID: <106377.c750953599@nixpkgs.nixlore.dev>
In-Reply-To: <106377@nixpkgs.nixlore.dev>
References: <106377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106377#issuecomment-750953599
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upstream changed to SDL2 backend by default in ppy/osu@285e62b , which cause cursor stuck on my system.

Maybe it is missing some X11 libs? I can take a look, but it is probably better to merge this PR first.
