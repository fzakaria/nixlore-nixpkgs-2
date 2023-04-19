From: "seam345" <seam345@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wrapGAppsHook fixes
Date: Wed, 19 Apr 2023 19:23:38 +0000
Message-ID: <227005.c1515255814@nixpkgs.nixlore.dev>
In-Reply-To: <227005@nixpkgs.nixlore.dev>
References: <227005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227005#issuecomment-1515255814
X-GitHub-Login: seam345
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I was initially surprised to see `wrapQtAppsHook` in vlc but opening the file chooser still persisted the error and (I'll be honest) i never checked what the wrapQt does differently/ or otherwise but adding the `wrapGAppsHook` worked (for me) so i just bulldozed ahead :D
